"""Collect the full candidate complement; saved coverage is a discovery hint."""
from pathlib import Path
import hashlib
import json
import subprocess

HERE = Path(__file__).resolve().parent
source = HERE / 'candidate_union.cpp'
code = source.read_text()
assert code.count('samples<100') == 1 and code.count('sample_uncovered') == 1
code = code.replace('samples<100', 'samples<int(target-covered)')
code = code.replace('sample_uncovered', 'uncovered_indices')
anchor = 'if (pool.consumed==pool.rows) pool.finish();'
assert code.count(anchor) == 1
code = code.replace(anchor, 'require(pool.consumed==pool.rows, "Full diagnostic pool scan required");\n'
                    '    pool.finish();\n'
                    '    std::ofstream bitmap(std::string(argv[2])+".coverage", std::ios::binary);\n'
                    '    require(bool(bitmap), "Cannot save candidate-only bitmap");\n'
                    '    bitmap.write(reinterpret_cast<const char*>(coverage.words.data()),\n'
                    '                 coverage.words.size()*sizeof(std::uint64_t));\n'
                    '    bitmap.close(); require(bool(bitmap), "Candidate bitmap write failed");')
out = HERE / 'candidate_tail_union.cpp'
with out.open('x') as stream:
    stream.write(code)
subprocess.run(['g++', '-O3', '-std=c++20', str(out), '-o', str(HERE / 'candidate_tail_union')], check=True)
report = {'candidate_only': True, 'complete_source': False,
          'saved_coverage_not_a_proof_input': True,
          'inputs': {p.name: {'bytes': p.stat().st_size, 'sha256': hashlib.sha256(p.read_bytes()).hexdigest()}
                     for p in (Path(__file__), source, HERE / 'candidate_rows.hpp')},
          'output': {'bytes': out.stat().st_size, 'sha256': hashlib.sha256(out.read_bytes()).hexdigest()}}
with (HERE / 'tail_census_build001.json').open('x') as stream:
    stream.write(json.dumps(report, sort_keys=True, indent=2) + '\n')
print(json.dumps({'candidate_only': True, 'complete_source': False, 'compiled': True}))
