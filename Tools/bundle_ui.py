from pathlib import Path
import sys, zipfile, subprocess, tempfile, hashlib
root=Path(__file__).resolve().parents[1]
path=root/'Recovered-39475-UI-Source.zip'
supported = ['recover_body.py','generate_swift.py','extract_core_ui.py','check_recovered.py',
             'check_ipa.py','unpack_ui.py','index_types.py','index_ui_symbols.py','local_snapshot.py','views.json','bodies.json','PierreHost.swift.in',
             'AttachmentAdapter.swift.in','pierre-hashes.json','bundle_ui.py']
files=[Path('Tools')/name for name in supported]
files += [p.relative_to(root) for p in (root/'Recovered').rglob('*') if p.is_file() and
          not set(p.parts).intersection({'SimBuild','DerivedData','xcuserdata','Captures','.git'}) and
          p.suffix not in ('.ipa','.log','.xcuserstate','.DS_Store')]
files.append(Path('.github/workflows/xcode-build.yml'))
with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED) as z:
    for file in sorted(files):
        z.write(root/file,file.as_posix())
with zipfile.ZipFile(path) as z, tempfile.TemporaryDirectory() as temp:
    assert z.testzip() is None
    z.extractall(temp)
    for cmd in ['generate_swift','check_recovered']:
        subprocess.run([sys.executable,'Tools/'+cmd+'.py'],cwd=temp,check=True)
    changed=[str(p) for p in files if (root/p).read_bytes()!=(Path(temp)/p).read_bytes()]
    assert not changed, changed
print('Reproduced',len(files),'files. Source SHA256:',hashlib.sha256(path.read_bytes()).hexdigest())
