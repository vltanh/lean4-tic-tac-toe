#!/usr/bin/env python3
"""Translate a cubic misère strategy graph into Lean replay modules."""

import argparse
from array import array
import base64
from dataclasses import dataclass
from functools import cache
import itertools
import json
import mmap
from pathlib import Path

GROUP_SIZE = 24
GROUPS_PER_MODULE = 8
ROWS_PER_BLOCK = 8
STOCK_BLOCK_SIZE = 12
OPENING_REPRESENTATIVES = (0, 1, 4)
NUMERAL_MODULE = 'TicTacToe.«3D».Misere.Three.PackedNumeral'
REPLAY_PREFIX = 'TicTacToe.«3D».Misere.Three.'
DEPENDENCY_TABLE_MODULE = REPLAY_PREFIX + 'DependencyTable'


class Bits:
    def __init__(self):
        self.value = 0
        self.width = 0

    def add(self, value, width):
        if not 0 <= value < 1 << width:
            raise ValueError(f'Value {value} exceeds a {width}-bit field.')
        self.value |= value << self.width
        self.width += width


def numeral(value):
    hexadecimal = format(value, 'x')
    if len(hexadecimal) < 48:
        return '0x' + hexadecimal
    byte_count = (value.bit_length() + 31) // 32 * 4
    encoded = base64.b85encode(value.to_bytes(byte_count, 'big')).decode('ascii')
    return f'(packedNat% "{encoded}")'


class Graph:
    """Index the text graph without retaining the move payloads in memory."""

    def __init__(self, text):
        self.text = text
        self.offsets = array('Q')
        self.widths = [array('I') for _ in range(28)]
        text.seek(0)
        offset = 0
        while line := text.readline():
            label, won, width, _ = line.split(maxsplit=3)
            index = int(label)
            missing = index + 1 - len(self.offsets)
            if missing > 0:
                self.offsets.extend([0] * missing)
            self.offsets[index] = offset
            if won == b'0':
                self.widths[int(width)].append(index)
            offset += len(line)

    def row(self, label):
        start = self.offsets[label]
        stop = self.text.find(b'\n', start)
        index, won, width, first, second, *data = map(int, self.text[start:stop].split())
        assert index == label
        return won, width, data[:first], data[first:first + second], data[first + second:]

    @staticmethod
    def edges(words):
        start = 0
        while start < len(words):
            width = words[start]
            assert width >= 2 and start + 1 + width <= len(words)
            stop = start + 1 + width
            yield words[start + 1:stop]
            start = stop

    def replies(self, words):
        # Compose the first move and its reply into one map of retained cells.
        for move, intermediate, *parent_cells in self.edges(words):
            won, _, _, _, data = self.row(intermediate)
            assert won
            [(reply, child, *child_cells)] = self.edges(data)
            yield move, parent_cells[reply], [parent_cells[cell] for cell in child_cells], child

    def restrict_to(self, roots):
        """Visit the losing positions used by the specified opening proofs."""
        seen = bytearray(len(self.offsets))
        reachable = [array('I') for _ in self.widths]
        waiting = list(roots)
        while waiting:
            label = waiting.pop()
            if seen[label]:
                continue
            seen[label] = 1
            won, width, _, _, data = self.row(label)
            assert not won
            reachable[width].append(label)
            if data and data[0] >= 0:
                for _, intermediate, *_ in self.edges(data):
                    _, _, _, _, replies = self.row(intermediate)
                    [(_, child, *keep)] = self.edges(replies)
                    waiting.append(child)
        self.widths = [array('I', sorted(labels)) for labels in reachable]


@dataclass
class Group:
    index: int
    rows: array
    width: int
    layer: str


@dataclass
class Layer:
    name: str
    width: int
    groups: list[Group]


def group_positions(graph):
    by_position = array('i', [-1]) * len(graph.offsets)
    offset = array('B', [0]) * len(graph.offsets)
    groups = []
    layers = []
    capacity = GROUP_SIZE * GROUPS_PER_MODULE
    for width, rows in enumerate(graph.widths):
        for start in range(0, len(rows), capacity):
            name = f'W{width}P{start // capacity}'
            layer = Layer(name, width, [])
            stop = min(start + capacity, len(rows))
            for group_start in range(start, stop, GROUP_SIZE):
                group = Group(len(groups), rows[group_start:group_start + GROUP_SIZE], width, name)
                for i, label in enumerate(group.rows):
                    by_position[label] = group.index
                    offset[label] = i
                groups.append(group)
                layer.groups.append(group)
            layers.append(layer)
    return groups, layers, by_position, offset


def encode_row(width, first, second, tag, strategy, reference_bits):
    data = Bits()
    data.add(width, 5)
    data.add(len(first), 6)
    data.add(len(second), 6)
    data.add(tag, 3)
    for target in first + second:
        data.add(target, width)
    if tag == 0:
        data.add(len(strategy), 5)
        cell_bits = max(1, (width - 1).bit_length())
        for move, reply, keep, child in strategy:
            data.add(move, cell_bits)
            data.add(reply, cell_bits)
            data.add(child, reference_bits)
            data.add(len(keep), 5)
            for cell in keep:
                data.add(cell, cell_bits)
    elif tag == 1:
        data.add(strategy[0], width)
    elif tag == 4:
        data.add(strategy[0], width)
        data.add(width // 2, 5)
    else:
        assert tag == 5 and len(strategy) == width
        for mate in strategy:
            data.add(mate + 1, max(1, width.bit_length()))
    return data


def block_literal(rows):
    offsets = [0]
    contents = Bits()
    for row in rows:
        contents.add(row.value, row.width)
        offsets.append(contents.width)
    width = max(1, offsets[-1].bit_length())
    boundaries = Bits()
    for offset in offsets:
        boundaries.add(offset, width)
    return f'⟨{len(rows)}, {width}, {numeral(boundaries.value)}, {numeral(contents.value)}⟩'


def bits(mask):
    while mask:
        low = mask & -mask
        yield low
        mask ^= low


def stock_plan(width, targets, reserve):
    """Record the reachable replies of a successful fixed-reserve search."""
    full = (1 << width) - 1
    states = []

    @cache
    def forbidden(first):
        poison = 0
        for line in targets:
            missing = line & ~first
            if not missing:
                return full
            if not (missing & (missing - 1)):
                poison |= missing
        return poison

    @cache
    def search(first, second):
        free = full & ~(first | second)
        safe = free & ~forbidden(first)
        stock = free & reserve
        choices = []
        if safe.bit_count() + (safe & stock).bit_count() > stock.bit_count():
            for move in bits(safe):
                after = first | move
                preferred = safe & ~forbidden(after)
                available = stock & ~move
                ordered = itertools.chain(bits(available & preferred), bits(available & ~preferred))
                for reply in ordered:
                    child = search(after, second | reply)
                    if child is not None:
                        choices.append((move.bit_length() - 1, reply.bit_length() - 1, child))
                        break
                else:
                    return None
        states.append((first, second, choices))
        return len(states) - 1

    root = search(0, 0)
    if root is None:
        raise ValueError('A recorded reserve does not give a strategy.')
    needed = set()
    waiting = [root]
    while waiting:
        i = waiting.pop()
        if i not in needed:
            needed.add(i)
            waiting.extend(child for _, _, child in states[i][2])
    ordered = sorted(needed)
    references = {i: index for index, i in enumerate(ordered)}
    plan = []
    for i in ordered:
        first, second, choices = states[i]
        plan.append((first, second, [(p, q, references[child]) for p, q, child in choices]))
    search.cache_clear()
    forbidden.cache_clear()
    return plan


def emit_stock_plan(name, width, states):
    references = max(1, (len(states) - 1).bit_length())
    cell_bits = max(1, (width - 1).bit_length())
    blocks = []
    for first, second, choices in states:
        data = Bits()
        data.add(first, width)
        data.add(second, width)
        data.add(len(choices), 5)
        for move, reply, child in choices:
            data.add(move, cell_bits)
            data.add(reply, cell_bits)
            data.add(child, references)
        blocks.append(data)
    lines = [f'def {name}Blocks : Nat → Option StockPlan.Block']
    lines.extend(f'  | {i // STOCK_BLOCK_SIZE} => some {block_literal(blocks[i:i + STOCK_BLOCK_SIZE])}'
                 for i in range(0, len(blocks), STOCK_BLOCK_SIZE))
    return [*lines, '  | _ => none',
            f'def {name} : StockPlan.Book := ⟨{len(states)}, {STOCK_BLOCK_SIZE}, {references}, {name}Blocks⟩']


def row_data(graph, group):
    result = []
    needed = set()
    for label in group.rows:
        won, width, first, second, data = graph.row(label)
        assert not won and width == group.width
        if data and data[0] < 0:
            kind = {-1: 1, -3: 4, -5: 5}[data[0]]
            result.append((first, second, kind, data[1:]))
        else:
            replies = list(graph.replies(data))
            needed.update(reply[3] for reply in replies)
            result.append((first, second, 0, replies))
    return result, sorted(needed)


def emit_layer(output, graph, layer, groups, by_position, offset, stock_plans=False):
    # A module shares its imported proof groups across its row tables.
    dependencies = {}
    prepared = []
    for group in layer.groups:
        rows, needed = row_data(graph, group)
        references = {child: i for i, child in enumerate(needed)}
        width = max(1, (len(needed) - 1).bit_length())
        blocks = []
        stocks = []
        for i, (first, second, tag, strategy) in enumerate(rows):
            if tag == 0:
                strategy = [(p, q, keep, references[child]) for p, q, keep, child in strategy]
            if tag == 4 and stock_plans and layer.width >= 14:
                stocks.append((i, stock_plan(layer.width, first, strategy[0])))
            blocks.append(encode_row(layer.width, first, second, tag, strategy, width))
        for child in needed:
            assert by_position[child] >= 0 and groups[by_position[child]].width < layer.width
            dependencies.setdefault(by_position[child], len(dependencies))
        prepared.append((group, needed, width, blocks, stocks))
    imports = sorted({groups[group].layer for group in dependencies})
    covered = layer.width >= 11
    use_tree = bool(dependencies) and layer.width >= 12
    prefix = next((group.index for group, needed, _, _, _ in prepared if needed), 0)
    lines = [f'namespace {output.name}']
    if dependencies:
        entries = ',\n'.join(f'  ⟨group{group}, valid{group}⟩' for group in dependencies)
        if use_tree:
            lines += [f'def moduleGroupAt{prefix} : Nat → Option ProvedGroup := dependencyTable%[',
                entries + ']']
        else:
            lines += [f'def moduleGroups{prefix} : Array ProvedGroup := #[', entries, ']',
                f'def moduleGroupAt{prefix} (i : Nat) : Option ProvedGroup := moduleGroups{prefix}[i]?']
    group_bits = max(1, (len(dependencies) - 1).bit_length())
    for group, needed, width, blocks, stocks in prepared:
        index = group.index
        lines.append(f'def blocks{index} : Nat → Option Packed.Block')
        for start in range(0, len(blocks), ROWS_PER_BLOCK):
            literal = block_literal(blocks[start:start + ROWS_PER_BLOCK])
            lines.append(f'  | {start // ROWS_PER_BLOCK} => some {literal}')
        lines.append('  | _ => none')
        if needed:
            row_bits = max(1, max(offset[child] for child in needed).bit_length())
            packed = Bits()
            for child in needed:
                packed.add(dependencies[by_position[child]], group_bits)
                packed.add(offset[child], row_bits)
            lines += [f'def children{index} : Nat → Option ProvedPosition :=',
                f'  packedDependencies moduleGroupAt{prefix} {group_bits} {row_bits}'
                f' {len(needed)} {numeral(packed.value)}']
        else:
            lines += [f'def children{index} : Nat → Option ProvedPosition', '  | _ => none']
        stock_lookup = 'fun _ => none'
        if stocks:
            stock_lookup = f'stockBooks{index}'
            for i, plan in stocks:
                lines.extend(emit_stock_plan(f'stock{index}Row{i}', layer.width, plan))
            lines += [f'def {stock_lookup} : Nat → Option StockPlan.Book',
                      *(f'  | {i} => some stock{index}Row{i}' for i, _ in stocks), '  | _ => none']
        lines += [f'def group{index} : ProofGroup := ⟨{len(blocks)}, Packed.lookup blocks{index}'
            f' {ROWS_PER_BLOCK} {width}, children{index}, {stock_lookup}⟩',
            f'theorem valid{index} : group{index}.check = true := '
            + ('ProofGroup.checkedCovered (by decide +kernel)' if covered else 'by decide +kernel')]
    header = ['module']
    if any('packedNat%' in line for line in lines):
        header.append(f'meta import {NUMERAL_MODULE}')
    if use_tree:
        header += [f'meta import {DEPENDENCY_TABLE_MODULE}', f'public import {DEPENDENCY_TABLE_MODULE}']
    header.append('public import ' + REPLAY_PREFIX + ('CoveredReplay' if covered else 'PackedDependencies'))
    header += [f'public import {output.name}.{name}' for name in imports]
    header += ['@[expose] public section', 'open CubicMisere.Replay',
        'set_option maxHeartbeats 0', 'set_option maxRecDepth 24000']
    with (output / f'{layer.name}.lean').open('x') as file:
        print('\n'.join(header + lines + [f'end {output.name}']), file=file)
    return layer.width, layer.name, imports


def emit_solution(output, openings, graph, groups, by_position, offset):
    imports = sorted({groups[by_position[root]].layer for _, _, root, *_ in openings})
    lines = ['module'] + [f'public import {output.name}.{layer}' for layer in imports]
    lines += ['open CubicMisere CubicMisere.Replay', 'set_option maxHeartbeats 0',
        'set_option maxRecDepth 24000', f'namespace {output.name}']
    for p, q, root, *layout in openings:
        won, width, first, second, _ = graph.row(root)
        assert not won and width == len(layout)
        index, row = by_position[root], offset[root]
        lines += [f'private abbrev opening{p} : Reply 27 := ⟨{q}, {layout}, {first}, {second}⟩',
            f'public theorem reply{p} : Outcome false (singleton {p}) (singleton {q}) := by',
            f'  have rest : Certified opening{p}.child :=',
            f'    (group{index}.result valid{index} ⟨{row}, by decide +kernel⟩).certifyAt (by decide +kernel)',
            f'  exact refute_opening (p := {p}) (r := opening{p}) (by decide +kernel) rest']
    for p, q, *_ in openings:
        lines += [f'public theorem opening{p}Loses : Outcome true empty (singleton {p}) :=',
            f'  Outcome.win {q} ⟨id, fun occupied => occupied.elim (by decide) id⟩',
            f'    (singleton_safe {q}) reply{p}']
    if {p for p, *_ in openings} == set(OPENING_REPRESENTATIVES):
        results = 'opening0Loses opening1Loses opening4Loses'
        lines += ['public theorem uniqueWinningOpening : ∀ p : Cell, winsOpening p ↔ p = 13 :=',
            f'  uniqueness_of_representatives {results}',
            'public theorem noncentralOpeningLoses (p : Cell) (h : p ≠ 13) :',
            '    Outcome true empty (singleton p) :=',
            f'  noncentral_loses_of_representatives {results} p h']
    lines.append(f'end {output.name}')
    with (output / 'Solution.lean').open('x') as file:
        print('\n'.join(lines), file=file)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('graph', type=Path)
    parser.add_argument('roots', type=Path)
    parser.add_argument('output', type=Path)
    parser.add_argument('--opening', type=int, choices=OPENING_REPRESENTATIVES,
        help='Build the replay for one representative opening.')
    parser.add_argument('--stock-plans', action='store_true',
        help='Emit explicit replies for fixed-reserve searches on wider positions.')
    args = parser.parse_args()
    openings = [list(map(int, line.split())) for line in args.roots.read_text().splitlines()]
    if args.opening is not None:
        openings = [opening for opening in openings if opening[0] == args.opening]
    if (not openings or len(openings) != len({p for p, *_ in openings}) or
            any(p not in OPENING_REPRESENTATIVES or not 0 <= q < 27 or q == p
                for p, q, *_ in openings)):
        parser.error('The roots must give a legal reply for each selected representative.')
    args.output.mkdir()
    with args.graph.open('rb') as file, mmap.mmap(file.fileno(), 0, access=mmap.ACCESS_READ) as data:
        graph = Graph(data)
        if args.opening is not None:
            graph.restrict_to(root for _, _, root, *_ in openings)
        groups, layers, by_position, offset = group_positions(graph)
        manifest = [emit_layer(args.output, graph, layer, groups, by_position, offset, args.stock_plans)
                    for layer in layers]
        emit_solution(args.output, openings, graph, groups, by_position, offset)
    with (args.output / 'layers.json').open('x') as file:
        json.dump(manifest, file)


if __name__ == '__main__':
    main()
