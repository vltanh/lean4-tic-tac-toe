"""Retain original masks with positive marginal candidate coverage only.

This creates small proof-input candidates. It does not replay local games,
and the eventual source gate must reconstruct the entire union from empty.
"""
from pathlib import Path
import hashlib
import json
import struct
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


def replace(text, old, new):
    assert text.count(old) == 1, old
    return text.replace(old, new)


source = HERE / 'candidate_union.cpp'
pool = HERE / 'pool001.bin'
inputs = {str(path.relative_to(ROOT)): meta(path) for path in
          (Path(__file__), source, pool, HERE / 'candidate_rows.hpp')}
code = source.read_text()
code = replace(code, 'require(argc == 4,', 'require(argc == 5,')
code = replace(code, 'Matching matcher;', '''Matching matcher;
    std::ofstream originals(argv[4], std::ios::binary);
    require(bool(originals), "Cannot write compact originals");
    originals.write("D5POOL1",8);
    for(int i=0;i<8;++i) originals.put(0);
    std::uint64_t retained=0;''')
code = replace(code, 'const auto record = pool.next();',
               'const auto record = pool.next();\n        const auto covered_before=covered;')
code = replace(code, 'if (pool.consumed % 10000 == 0) {', '''if (covered>covered_before) {
            originals.put(record.reply); originals.put(record.axis);
            for(auto mask:record.masks) for(int i=0;i<4;++i) originals.put((mask>>(8*i))&255);
            ++retained;
        }
        if (pool.consumed % 10000 == 0) {''')
code = replace(code, 'if (pool.consumed==pool.rows) pool.finish();', '''require(pool.consumed==pool.rows,"Full compaction scan required");
    pool.finish();
    originals.seekp(8);
    for(int i=0;i<8;++i) originals.put((retained>>(8*i))&255);
    originals.close(); require(bool(originals),"Compact archive write failed");''')
anchor = '<< ' + json.dumps(',"rows":') + ' << pool.rows'
code = replace(code, anchor, anchor + ' << ' + json.dumps(',"retained_rows":') + ' << retained')
cpp = HERE / 'compact_originals.cpp'
with cpp.open('x') as stream:
    stream.write(code)
subprocess.run(['g++', '-O3', '-std=c++20', str(cpp), '-o', str(HERE / 'compact_originals')], check=True)
report, output = HERE / 'compact_originals001.json', HERE / 'compact_originals001.bin'
assert not report.exists() and not output.exists()
subprocess.run([str(HERE / 'compact_originals'), str(pool), str(report), '900', str(output)], check=True)
result = json.loads(report.read_text())
assert result['scanned_rows'] == 665338 and result['covered'] == 153443608 and result['missing'] == 31358
raw = output.read_bytes()
assert raw[:8] == b'D5POOL1\0'
count, = struct.unpack_from('<Q', raw, 8)
assert count == result['retained_rows'] and len(raw) == 16 + count * 22
assert all(meta(ROOT / name) == pin for name, pin in inputs.items())
record = {'candidate_only': True, 'complete_source': False, 'fresh_local_games_replayed': False,
          'all_retained_rows_have_positive_marginal_gain': True,
          'candidate_union_preserved_exactly': True,
          'covered': result['covered'], 'remaining': result['missing'],
          'rows': count, 'inputs': inputs,
          'outputs': {str(path.relative_to(ROOT)): meta(path) for path in (cpp, report, output)}}
with (HERE / 'compact_originals001_inputs.json').open('x') as stream:
    stream.write(json.dumps(record, sort_keys=True, indent=2) + '\n')
print(json.dumps({'retained_rows': count, 'covered': result['covered'], 'missing': result['missing'],
                  'complete_source': False, 'output': meta(output)}, sort_keys=True), flush=True)
