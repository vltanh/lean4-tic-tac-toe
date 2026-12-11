"""Freeze original-only O104 -> O100 candidate catalogs, without source claims."""
if not __debug__:
    raise RuntimeError('Assertions required.')
import argparse
import hashlib
import json
from pathlib import Path
import domains as d


def meta(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest()}


def crop(masks,axis,occupied):
    result=list(masks)
    for p in occupied:
        c=(p//25,p//5%5,p%5)
        pair=[c[j] for j in range(3) if j!=axis]
        result[c[axis]] &= ~(1 << (5*pair[0]+pair[1]))
    return result


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--ghost',type=int,choices=(63,123),required=True)
    args=parser.parse_args()
    base,before,_=d.frame(args.ghost)
    source=d.CASE/f'last4_fibers/extensions/both_primary_{args.ghost}/complete/source.json'
    pin=meta(source);data=json.loads(source.read_text())
    old_before=frozenset({3,20,33,62,93,186-args.ghost,104})
    assert frozenset(data['before_o7'])==old_before
    assert frozenset(data['base_x6'])=={0,1,4,41,83,args.ghost}
    records=[];seen=set();skipped=0
    for index,(oo,axis,masks) in enumerate(data['supports']):
        old_o=frozenset(oo)
        assert len(old_o)==8 and old_before<=old_o
        extra=old_o-old_before;assert len(extra)==1
        q,=extra
        if q==100 or q in base or q in before:
            skipped+=1;continue
        o=(old_o-{104})|{100}
        assert len(o)==8 and before<=o and o-base==o
        row=[sorted(o),axis,crop(masks,axis,base|o)]
        key=json.dumps(row,separators=(',',':'))
        if key in seen:continue
        seen.add(key)
        records.append({'row':row,'origin':{'file':str(source.relative_to(d.ROOT)),
                        'support_index':index,'operation':'replace_O104_by_O100_and_crop'}})
    assert meta(source)==pin
    output={'format':'EARLY104-H8-CANDIDATE-CATALOG-V1','candidate_only':True,
            'complete_source':False,'ghost':args.ghost,'base_x5':sorted(base),
            'before_o7':sorted(before),'source_pins':{str(source.relative_to(d.ROOT)):pin},
            'skipped_reply100_or_occupied':skipped,'records':records}
    path=d.HERE/f'catalog{args.ghost}.json'
    assert not path.exists(),'Catalog is immutable.'
    path.write_text(json.dumps(output,sort_keys=True,separators=(',',':'))+'\n')
    print(json.dumps({'ghost':args.ghost,'source_originals':len(data['supports']),
                      'catalog_rows':len(records),'skipped':skipped,'catalog':meta(path)}))


if __name__=='__main__':main()
