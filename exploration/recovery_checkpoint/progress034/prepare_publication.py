#!/usr/bin/env python3
"""Prepare an exact whitelist only after both canonical releases are complete."""
from pathlib import Path
import argparse
import hashlib
import json
import subprocess

BASE='9619aef47cacd25137b1a13f568d0e3023c66b22'
TREE='a23d4f52aad4702208145cce9cff1417b2fb11e4'
PREFIX='ordinary-5x5x5/recovered_second_1_123/'
HERE=Path(__file__).resolve().parent
DOCS=('README.md','ordinary-5x5x5/README.md','ordinary-5x5x5/CURRENT_FRONTIER.md',
      PREFIX+'README.md',PREFIX+'ci.py',PREFIX+'gate_manifest.json',
      '.github/workflows/second123_composition.yml')


def read(path):return json.loads(Path(path).read_text())


def metadata(path):
    raw=Path(path).read_bytes()
    return {'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--public',type=Path,required=True)
    parser.add_argument('--proof-manifest',type=Path,required=True)
    parser.add_argument('--inventory-manifest',type=Path,required=True)
    args=parser.parse_args();root=args.public.resolve()
    git=lambda *a:subprocess.check_output(['git',*a],cwd=root,text=True).strip()
    assert git('rev-parse','HEAD')==BASE and git('rev-parse','HEAD^{tree}')==TREE
    assert git('diff','--cached','--name-only')==''
    assert not (root/PREFIX/'__init__.py').exists()
    proof=read(args.proof_manifest);inventory=read(args.inventory_manifest)
    assert proof['public_base']==BASE and proof['complete_canonical_replay'] is True and proof['gates']==32
    assert args.inventory_manifest.resolve()==root/PREFIX/'inventory_release.json'
    assert inventory['format']=='SECOND123-INVENTORY-CANONICAL-RELEASE-V1'
    assert inventory['complete_inventory_union'] is True
    state=read(root/'.second123_recovery/state.json')
    assert len(state['passed'])==32 and not state['failed']
    release=read(root/PREFIX/'release.json')
    assert release['all_32_receipts_fresh'] is True and release['all_proof_inputs_public'] is True
    outer=read(root/PREFIX/'root_opening123/verified.json')
    union=read(root/PREFIX/'winning_attack/inventory_closure001/verified.json')
    assert outer['complete_second_position'] is True and outer['unresolved']==[]
    assert union['complete_inventory_union'] is True and union['thirds']==654 and union['new_thirds']==109
    assert union['known_second_choices']==[0,4,37,57,67,87,120,121,123,124]
    files={}
    for package in (proof,inventory):
        assert isinstance(package['files'],dict) and package['files']
        for name,pin in package['files'].items():
            assert name.startswith(PREFIX)
            actual=metadata(root/name)
            for key in ('bytes','sha256','git_blob'):
                if key in pin:assert actual[key]==pin[key],('Changed release file',name,key)
            assert name not in files or files[name]==actual
            files[name]=actual
    files[PREFIX+'inventory_release.json']=metadata(args.inventory_manifest)
    for name in DOCS:files[name]=metadata(root/name)
    # Every frozen dependency must be in this exact release or unchanged in
    # the published base. This also rejects unrelated tracked edits.
    base={}
    for row in subprocess.check_output(['git','ls-tree','-r','-z',BASE],cwd=root).split(b'\0'):
        if row:
            header,name=row.split(b'\t',1);base[name.decode()]=header.split()[2].decode()
    for name in git('diff','--name-only').splitlines():assert name in DOCS,('Unexpected tracked edit',name)
    all_inputs={}
    for report in (outer,union):
        for name,pin in report['proof_inputs'].items():
            actual=metadata(root/name)
            assert actual['bytes']==pin['bytes'] and actual['sha256']==pin['sha256']
            assert name not in all_inputs or all_inputs[name]==actual
            all_inputs[name]=actual
            assert name in files or base.get(name)==actual['git_blob'],('Unpublished dependency',name)
    files={name:pin for name,pin in sorted(files.items()) if pin['git_blob']!=base.get(name)}
    assert set(files)&set(base)==set(DOCS[:3])
    assert PREFIX+'release.json' in files and PREFIX+'inventory_release.json' in files
    plan={'repository_full_name':'vltanh/lean4-tic-tac-toe','branch_name':'research/ordinary-five-cube',
          'base_sha':BASE,'base_tree_sha':TREE,'files':files,'changed_file_count':len(files),
          'total_bytes':sum(pin['bytes'] for pin in files.values()),
          'new_canonical_gates':33,'third_inventory':654,'known_second_choices':union['known_second_choices'],
          'complete_second_position':{'X2':[1,123],'O2':[31,62]},
          'complete_first_position':False,'empty_board_solved':False,
          'unique_runtime_proof_inputs':len(all_inputs)}
    objects={line.split()[0] for line in git('rev-list','--objects',BASE).splitlines()}
    uploaded={name:pin['git_blob'] for name,pin in files.items() if pin['git_blob'] in objects}
    for name,value in (('publication_plan.json',plan),('publication_uploaded.json',uploaded)):
        path=HERE/name
        assert not path.exists(),'Use a new immutable plan or its saved uploader state'
        path.write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:v for k,v in plan.items() if k!='files'},sort_keys=True))


if __name__=='__main__':main()
