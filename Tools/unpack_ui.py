"""Unpack every regular member, preserving exact relative names. Index UI evidence separately."""
import json, zipfile, sys, hashlib, plistlib, re, struct
from pathlib import Path
root = Path(__file__).resolve().parents[1]
out = root / 'Recovered'
report = json.loads((out/'bodies.json').read_bytes())
def digest(data):
    return hashlib.sha256(data).hexdigest()
def save(file, obj):
    file.write_text(json.dumps(obj,ensure_ascii=False,indent=2)+'\n',encoding='utf8',newline='\n')
base = root/'.build'/'source-39475'
entries = []
with zipfile.ZipFile(sys.argv[1]) as package:
    executable = package.read('Payload/Grok Build.app/cursor-ios')
    if digest(executable) != report['sha256']:
        raise ValueError('Unexpected main app')
    for item in package.infolist():
        path = (base / item.filename).resolve()
        if not path.is_relative_to(base.resolve()) or ':' in item.filename:
            raise ValueError(item.filename)
        if item.is_dir():
            path.mkdir(parents=True, exist_ok=True)
            continue
        payload = package.read(item)
        path.parent.mkdir(parents=True, exist_ok=True)
        if not path.exists():
            path.write_bytes(payload)
        if path.read_bytes()!=payload:
            raise ValueError(f'Existing unpacked file differs: {path}')
        entries.append(dict(path=item.filename,bytes=len(payload),sha256=digest(payload)))
    save(out/'package-39475.json',dict(members=len(package.infolist()),files=entries))
# Collect UI identifiers from the literal section, keeping offsets separate from call-site claims.
def unpack(fmt, offset):
    return struct.unpack_from('<'+fmt,executable,offset)
cursor=32
for _ in range(unpack('I',16)[0]):
    kind,length=unpack('II',cursor)
    if kind==25:
        for i in range(unpack('I',cursor+64)[0]):
            pos=cursor+72+80*i
            if executable.startswith(b'__cstring\0',pos):
                size,start=unpack('QI',pos+40)
    cursor+=length
literals = {}
for match in re.finditer(rb'(?:^|\x00)([a-z][a-zA-Z0-9]{1,45}(?:\.[a-zA-Z][a-zA-Z0-9]*){1,6}\.?)(?=\x00)',executable[start:start+size]):
    key=match[1].decode()
    if '.v1.' not in key and key.split('.')[0] in ('inbox','composer','profile','remoteControl','project','agentMetadata','modelsSheet','search','plan','workspace','addWorkspace','pullRequest','contextSheet','agents','agent','voiceCall','sidebar','review','auth','slashSheet','customize','appIconPicker','branchPicker','repoPicker','runtimeSheet','osPicker','agentRow','account','filter','usage','artifact','diff','chat','editor','markdown','billing','attachment','sideChats','files','newProject','editProject','remoteControlNux'):
        literals[key]=hex(start+match.start(1))
save(out/'ui-identifiers.json',literals)
print(len(entries),'files,',len(literals),'UI-related literal offsets')
