"""Check the archived transitive axiom inventory and frozen-definition hash."""
import hashlib,json,re
from pathlib import Path
root=Path(__file__).resolve().parents[1];project=root.parents[3]/'lean-squares'
expected='be0d3874c85540325b1c96535bdfaf4393ea71680406640b2f3f5908abb3ffb5'
assert hashlib.sha256((project/'AstraMath/Incomparable/Defs.lean').read_bytes()).hexdigest()==expected
meta=json.loads((root/'results/lean/Audit.meta.json').read_text());assert meta['status']==0
previous_path=root/'results/lean/audit.json'
previous=json.loads(previous_path.read_text()).get('source_hashes',{}) if previous_path.exists() else {}
for module in ['Bridge','Statement','Family','Geometry','Audit']:
    source=project/f'AstraSquares/{module}.lean'
    obj=project/f'.lake/build/lib/lean/AstraSquares/{module}.olean'
    build=json.loads((root/f'results/lean/{module}.meta.json').read_text())
    current=hashlib.sha256(source.read_bytes()).hexdigest()
    assert build['status']==0 and source.stat().st_mtime<=obj.stat().st_mtime, module
    expected_hash=build.get('source_sha256',previous.get(str(source.relative_to(project))))
    if expected_hash is not None:assert current==expected_hash, ('source changed since build',module)
    assert obj.stat().st_mtime <= (root/'results/lean/Audit.meta.json').stat().st_mtime, module
text=(root/'results/lean/Audit.log').read_text()
allowed={'propext','Classical.choice','Quot.sound'}
found=dict(re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",text))
assert 'AstraSquares.nine_tiles_from_28' in found and 'AstraSquares.geometric_box_iff' in found
for name,axioms in found.items():assert set(x.strip() for x in axioms.split(',') if x.strip())<=allowed,(name,axioms)
for p in (project/'AstraSquares').glob('*.lean'):
    assert not re.search(r'\b(sorry|admit|native_decide|bv_decide|ofReduceBool|axiom)\b',re.sub(r'/\-.*?\-/|--[^\n]*','',p.read_text(),flags=re.S)),p
out={'frozen_defs_sha256':expected,'axioms':found,'source_hashes':{str(p.relative_to(project)):hashlib.sha256(p.read_bytes()).hexdigest() for p in (project/'AstraSquares').glob('*.lean')}}
(root/'results/lean/audit.json').write_text(json.dumps(out,indent=2)+'\n')
print('PASS:',len(found),'transitive axiom inventories; frozen Defs hash; no prohibited proof constructs')
