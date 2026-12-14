"""Strict small-book container and explicit published-theorem bindings."""
if not __debug__:raise RuntimeError('Run with assertions enabled.')
from functools import lru_cache
from pathlib import Path,PurePosixPath
import gzip,hashlib,json
from three_round import verify as v
HERE=Path(__file__).resolve().parent;CASE=HERE.parent
FORMAT='seven-fifth-roots-v1'
BOOKS=frozenset(['outer9','outer19']+[prefix+label for prefix in ('row_','row_collision_book_') for label in ('121_122','121_123','122_123')])
FILES=frozenset(('README.md','proof.json.gz','data.py','row.py','outer.py','row_verify.py','outer_verify.py','strategy.py','verify.py'))
SOURCE_PACKAGES=frozenset(('normal_six','normal_universal','normal_companion','normal_seventh','inner_seventh','both_inner','endpoint93','clean_forced_companions','nonstar_companions','initial0_normal','delayed_counter','three_round','four_round','corner_normal'))

def parse(raw):
    def reject(value):raise ValueError('Nonfinite JSON: '+value)
    return json.loads(raw,object_pairs_hook=v.unique_object,parse_constant=reject)

def digest(path):
    h=hashlib.sha256()
    with path.open('rb') as source:
        while chunk:=source.read(1<<20):h.update(chunk)
    return h.hexdigest()

def checked_files():
    manifest=parse((HERE/'manifest.json').read_bytes())
    assert set(manifest)=={'format','complete','roots','o4','maximum_round','books','prefix_histories','new_book_responses','files','published_sources'}
    assert manifest['format']==FORMAT and manifest['complete'] is True
    assert manifest['o4']==[4,33,62,91] and manifest['maximum_round']==10
    assert manifest['prefix_histories']==90965 and manifest['new_book_responses']==898
    assert manifest['books']==sorted(BOOKS) and set(manifest['files'])==FILES
    assert len(manifest['roots'])==7 and len({tuple(x) for x in manifest['roots']})==7
    for name,meta in manifest['files'].items():
        assert set(meta)=={'bytes','sha256'} and type(meta['bytes']) is int and meta['bytes']>0
        path=HERE/name;assert path.stat().st_size==meta['bytes'] and digest(path)==meta['sha256'],name
    assert manifest['published_sources']
    packages=set()
    for name,meta in manifest['published_sources'].items():
        parts=PurePosixPath(name).parts
        assert len(parts)==2 and parts[0] in SOURCE_PACKAGES and '..' not in parts and '\\' not in name
        assert set(meta)=={'bytes','sha256'} and type(meta['bytes']) is int and meta['bytes']>0
        path=CASE/name;assert path.stat().st_size==meta['bytes'] and digest(path)==meta['sha256'],name
        packages.add(parts[0])
    assert packages==SOURCE_PACKAGES
    return manifest

@lru_cache(maxsize=1)
def load():
    checked_files()
    with gzip.open(HERE/'proof.json.gz','rb') as incoming:
        raw=incoming.read((1<<20)+1)
    assert len(raw)<=1<<20
    value=parse(raw);assert set(value)=={'format','books'} and value['format']==FORMAT
    assert isinstance(value['books'],dict) and set(value['books'])==BOOKS
    for name,entry in value['books'].items():
        assert set(entry)=={'x','o','book','unknown'} and entry['unknown']==[]
        x,o=v.cells(entry['x']),v.cells(entry['o'])
        assert len(x)==len(o) in (6,7) and not x&o and not v.won(x) and not v.won(o)
        assert set(v.indexed_book(entry['book']))==v.BOARD-x-o
    return value['books']

def book(name):
    assert name in BOOKS
    return load()[name]

def book_hash(name):
    return hashlib.sha256(json.dumps(book(name),separators=(',',':'),sort_keys=True).encode()).hexdigest()
