"""Verify the Actions artifact against the local project and the original UI resource digests."""
import hashlib, json, plistlib, struct, sys, zipfile
from pathlib import Path
root = Path(__file__).resolve().parents[1]
app = root/'Recovered'/'Recovered'
archive = Path(sys.argv[1])
report = json.loads((root/'Recovered/bodies.json').read_bytes())
digest = lambda b: hashlib.sha256(b).hexdigest()
resources = {**report['resources'], **{k+'.bin':v for k,v in json.loads((root/'Tools/pierre-hashes.json').read_bytes()).items()}}
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
    prefix = 'Payload/Recovered.app/'
    files = set(z.namelist())
    assert len(files)==len(z.namelist()) and not any(x.endswith('/cursor-ios') for x in files)
    def read(name):
        return z.read(prefix+name)
    info=plistlib.loads(read('Info.plist'))
    assert info['CFBundleIdentifier']=='dev.zongruichd.Recovered'
    assert info['MinimumOSVersion']=='26.0' and set(info['UIDeviceFamily'])=={1,2}
    for key in ['NSCameraUsageDescription','NSMicrophoneUsageDescription','NSSpeechRecognitionUsageDescription']:
        assert info.get(key),key
    binary=read(info['CFBundleExecutable'])
    magic,cpu,_,kind=struct.unpack_from('<IIII',binary)
    assert (magic,cpu,kind)==(0xfeedfacf,0x100000c,2)
    assert digest(binary)!=report['sha256']
    for name,sha in resources.items():
        assert digest(read(name))==sha,name
    assert set(info['UIAppFonts'])=={n for n in resources if n.endswith(('.ttf','.otf'))}
    assert read('ViewIndex.json')==(app/'ViewIndex.json').read_bytes()
    views=json.loads(read('ViewIndex.json'))
    assert len(views)==len(report['views'])
    symbols=['CoreInbox','CoreConversation','CoreComposer','ComposerControls','AgentDetails','ReviewPanel',
             'WorkspacePanel','AccountPanel','RemoteWelcome','ComponentBrowser','VoicePanel','MarkupView','InboxContent','InboxDirectory','InboxEditor','InboxGlass']
    for s in symbols:
        assert s.encode() in binary,s
    print(json.dumps(dict(ipa=archive.name,sha256=digest(archive.read_bytes()),arm64=True,
        bundle=info['CFBundleIdentifier'],minimumOS=info['MinimumOSVersion'],deviceFamilies=info['UIDeviceFamily'],
        signatureFiles=any('_CodeSignature/' in f for f in files),matchedResources=sorted(resources),
        swiftTypes=symbols,indexEntries=len(views),viewEdges=sum(len(v['children']) for v in views)),indent=2))
