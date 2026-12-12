"""Derive a bounded candidate census without changing any public checker."""
from pathlib import Path
import hashlib
import json
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
PUBLIC = ROOT / 'ordinary-5x5x5/normal_companion'


def replace(text, old, new):
    assert text.count(old) == 1, old
    return text.replace(old, new)


def meta(path):
    raw = path.read_bytes()
    return {'bytes': len(raw), 'sha256': hashlib.sha256(raw).hexdigest()}


rows = (PUBLIC / 'rows.hpp').read_text()
rows = replace(rows, '#include "../normal_universal/hall.hpp"',
               '#include "../../../ordinary-5x5x5/normal_universal/hall.hpp"')
rows = replace(rows, '#include "../bulk_verify/check.cpp"',
               '#include "../../../ordinary-5x5x5/bulk_verify/check.cpp"')
rows = replace(rows, 'bit(3) | bit(93) | bit(120)', 'bit(1) | bit(4) | bit(93)')
rows = replace(rows, '{0,4,31,33,62,91,124}', '{0,31,33,62,91,120,124}')
code = (PUBLIC / 'check.cpp').read_text()
code = replace(code, '#include "rows.hpp"', '#include "candidate_rows.hpp"')
code = replace(code, 'require(argc == 3, "Usage: degree5_check ORIGINAL_MASK_POOL OUTPUT_REPORT");',
               'require(argc == 4, "Usage: candidate_union POOL REPORT BUDGET_SECONDS");\n'
               '    const double budget=std::stod(argv[3]);\n'
               '    require(budget>0 && budget<=3600, "Bad diagnostic budget");')
code = replace(code, 'while (pool.consumed < pool.rows) {',
               'while (pool.consumed < pool.rows) {\n'
               '        if (pool.consumed % 100 == 0 && std::chrono::duration<double>(\n'
               '            std::chrono::steady_clock::now()-started).count() >= budget) break;')
code = replace(code, 'pool.finish();', 'if (pool.consumed==pool.rows) pool.finish();')
code = replace(code, 'require(covered==target,"Incomplete companion support union");',
               '// Incompleteness is UNKNOWN; this is never a source proof.')
def escaped(value):
    return value.replace(chr(34), chr(92) + chr(34))

code = replace(code, escaped('"scope":"complete_companion_family","complete":true,'),
               escaped('"scope":"candidate_left_mask_union","complete_source":false,"candidate_only":true,'))
code = replace(code, escaped('"base_x":[3,93,120],"base_o":[0,4,31,33,62,91,124]'),
               escaped('"base_x":[1,4,93],"base_o":[0,31,33,62,91,120,124]'))
old = '<< "' + escaped(',"rows":') + '" << pool.rows << "' + escaped(',"total":') + '" << total'
new = ('<< "' + escaped(',"rows":') + '" << pool.rows << "' + escaped(',"scanned_rows":')
       + '" << pool.consumed << "' + escaped(',"total":') + '" << total')
code = replace(code, old, new)
code = replace(code, '"VERIFIED COMPANION covered "', '"CANDIDATE UNION covered "')
code = '// Candidate census only. Original local games are not replayed.\n' + code
for name, text in (('candidate_rows.hpp', rows), ('candidate_union.cpp', code)):
    with (HERE / name).open('x') as stream:
        stream.write(text)
subprocess.run(['g++', '-O3', '-std=c++20', str(HERE / 'candidate_union.cpp'),
                '-o', str(HERE / 'candidate_union')], check=True)
report = {'candidate_only': True, 'complete_source': False,
          'original_public_checker_unchanged': True,
          'inputs': {str(p.relative_to(ROOT)): meta(p) for p in
                     (Path(__file__), PUBLIC / 'rows.hpp', PUBLIC / 'check.cpp')},
          'outputs': {name: meta(HERE / name) for name in ('candidate_rows.hpp', 'candidate_union.cpp')}}
with (HERE / 'probe_build001.json').open('x') as stream:
    stream.write(json.dumps(report, sort_keys=True, indent=2) + '\n')
print(json.dumps({'candidate_only': True, 'complete_source': False, 'compiled': True}))
