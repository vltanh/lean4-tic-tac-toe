"""Emit exact nonsecret repository proof receipts for recovery through job logs."""
from pathlib import Path
import hashlib
import json

ROOT=Path(__file__).resolve().parents[3]
BASE=ROOT/'exploration/recovered_third_1_91_120/opening_lifts'
for name in ('second_verified.json','second_performance.json'):
    path=BASE/name;raw=path.read_bytes();data=json.loads(raw)
    if name=='second_verified.json':
        assert data['complete_second_positions'] is True and data['unresolved']==[]
        assert data['third_entry_bindings']==242 and data['fourth_interface_bindings']==28798
        assert data['fresh_fixture_subprocesses']==6 and len(data['fullplays'])==6
        assert data['known_second_choices']==[0,4,37,57,67,87,120,121,124]
        assert data['complete_first_position_claimed'] is False and data['empty_board_claimed'] is False
    result={'path':str(path.relative_to(ROOT)),'bytes':len(raw),
            'sha256':hashlib.sha256(raw).hexdigest(),
            'git_blob':hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest(),
            'content':raw.decode()}
    print('FIVECUBE_RECOVERY_FILE '+json.dumps(result,sort_keys=True,separators=(',',':')),flush=True)
