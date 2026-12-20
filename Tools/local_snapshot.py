"""Package optional local Inbox labels in a separate unsigned preview without changing code."""
from pathlib import Path
import json,zipfile,sys,hashlib,copy
source, content, output=map(Path,sys.argv[1:])
if output.resolve() in (source.resolve(),content.resolve()):raise ValueError('Choose a separate output')
values=json.loads(content.read_text(encoding='utf-8-sig'))
if set(values)!={'project','open','read'} or not isinstance(values['project'],str):raise ValueError('Expected project, open and read')
for k in ['open','read']:
    if not isinstance(values[k],list) or any(not isinstance(t,str) for t in values[k]): raise ValueError('Expected title arrays')
prefix='Payload/Recovered.app/'
with zipfile.ZipFile(source) as z:
    assert prefix+'Recovered' in z.namelist() and prefix+'InboxContent.json' not in z.namelist()
    assert not any('_CodeSignature/' in f or f.endswith('embedded.mobileprovision') for f in z.namelist())
    with zipfile.ZipFile(output,'w',compression=zipfile.ZIP_DEFLATED) as dest:
        for item in z.infolist():dest.writestr(copy.copy(item),z.read(item))
        dest.writestr(prefix+'InboxContent.json',json.dumps(values,ensure_ascii=False).encode())
    with zipfile.ZipFile(output) as result:
        assert result.testzip() is None
        assert {prefix+'InboxContent.json'}==set(result.namelist())-set(z.namelist())
        assert all(result.read(f)==z.read(f) for f in z.namelist())
print('Unchanged original files:',len(z.namelist()),'preview sha256:',hashlib.sha256(output.read_bytes()).hexdigest())
