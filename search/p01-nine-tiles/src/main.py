"""Materialize the nine-tile affine family; --out remains the pilot contract."""
from __future__ import annotations
import argparse
import json
from pathlib import Path
if __package__:
    from .check import check
else:
    from check import check


def family(n: int) -> dict:
    if type(n) is not int or n < 28:
        raise ValueError('This family has domain integer n >= 28')
    t=n-28
    return dict(type='tiling',dimension=2,container=[n,n,1],piece_count=9,pieces=[
        [0,0,0,1,28+t,1], [1,0,0,2,25+t,1], [3,0,0,7,17+t,1],
        [10,0,0,18+t,6,1], [10,6,0,9+t,11+t,1],
        [19+t,6,0,5,19+t,1], [24+t,6,0,4,22+t,1],
        [3,17+t,0,16+t,8,1], [1,25+t,0,23+t,3,1]])


def main():
    p=argparse.ArgumentParser();p.add_argument('--out',required=True,type=Path)
    p.add_argument('--min',type=int,default=28);p.add_argument('--max',type=int,default=40)
    a=p.parse_args()
    if not 28 <= a.min <= a.max:p.error('need 28 <= min <= max')
    a.out.mkdir(parents=True,exist_ok=True)
    with (a.out/'witnesses.jsonl').open('w') as out:
        for n in range(a.min,a.max+1):
            w=family(n);check(w,9);out.write(json.dumps(w)+'\n')
    (a.out/'metrics.json').write_text(json.dumps(dict(min=a.min,max=a.max,checked=a.max-a.min+1,pieces=9),indent=2)+'\n')
    print(f'Independently checked family witnesses for {a.min}..{a.max}')

if __name__=='__main__':main()
