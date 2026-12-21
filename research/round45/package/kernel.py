from pathlib import Path
import tempfile,subprocess as sp,json
report=json.loads(Path('../kernel.json').read_text())
with tempfile.TemporaryDirectory() as t:
    output=Path(t)/'proof.ndjson'
    with output.open('wb') as f:
        sp.run(['lake','env','leanexport','CollatzFormal','--',*report['roots']],stdout=f,check=True)
    cfg=report['config']
    cfg['export_file_path']=str(output)
    config=Path(t)/'config.json'
    config.write_text(json.dumps(cfg))
    sp.run(['nanoda_bin',config],check=True)
    cfg['permitted_axioms'].remove('propext')
    config.write_text(json.dumps(cfg))
    p=sp.run(['nanoda_bin',config],stdout=sp.PIPE,stderr=sp.STDOUT)
    if not p.returncode or b'propext' not in p.stdout: raise RuntimeError(p.stdout)
    print('Nanoda accepted the export and rejected the negative control')
