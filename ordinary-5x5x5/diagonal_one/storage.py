"""Strict standard-library readers for the public certificate files."""
from pathlib import Path
import array,gzip,json,sys

def unique_object(pairs):
    value=dict(pairs)
    assert len(value)==len(pairs), "Duplicate JSON object key"
    return value

def read_json(path):
    with gzip.open(path, 'rt', encoding='utf-8') as source:
        return json.load(source, object_pairs_hook=unique_object)

def read_coverage(path):
    path=Path(path);assert path.name.endswith('.json.gz')
    other=path.with_name(path.name[:-8]+'.coverage.gz')
    with gzip.open(other, 'rb') as source:raw=source.read()
    result=array.array('I');assert result.itemsize==4
    result.frombytes(raw)
    if sys.byteorder!='little':result.byteswap()
    return result
