from pathlib import Path
from tree_sitter import Language, Parser
import tree_sitter_swift
from pbxproj import XcodeProject
import xml.etree.ElementTree as xml
import re, json, hashlib
import plistlib

root = Path(__file__).resolve().parents[1]
out = root/'Recovered'
src = out/'Recovered'
project = out/'Recovered.xcodeproj'
pbx = project/'project.pbxproj'
assert XcodeProject.load(str(pbx)).get_target_by_name('Recovered')
raw=pbx.read_text()
assert 'Workbench' not in raw and 'Original' not in raw
assert set(re.findall(r'\b[A-F0-9]{24}\b',raw))==set(re.findall(r'([A-F0-9]{24}) = \{',raw))
scheme = xml.parse(project/'xcshareddata/xcschemes/Recovered.xcscheme')
assert all(x.get('BlueprintName')=='Recovered' for x in scheme.iter('BuildableReference'))
report=json.loads((out/'bodies.json').read_bytes())
rows = {r['name']:r for r in report['views']}
assert raw.count('INFOPLIST_FILE = Fonts.plist;')==2
info=plistlib.loads((out/'Fonts.plist').read_bytes())
assert set(info['UIAppFonts'])=={s for s in report['resources'] if s.endswith(('.otf','.ttf'))}
libraries=json.loads((src/'acknowledgements.json').read_bytes())['libraries']
assert len(libraries)==21 and len({x['name'] for x in libraries})==21
assert all(x['licenseText'].strip() for x in libraries)
assert 'ForEach(Projection.libraries' in (src/'Bodies/AcknowledgementsView.swift').read_text(encoding='utf8')
assert '.textSelection(.enabled)' in (src/'Bodies/AcknowledgementDetailView.swift').read_text(encoding='utf8')
for name,digest in report['resources'].items():
    assert hashlib.sha256((src/name).read_bytes()).hexdigest()==digest
icons=report['icons']
assert len(icons['glyphs'])==809 and len(icons['points'])==8
sites={x['at']:x for x in icons['sites']}
catalog=(src/'Assets.car').read_bytes()
app=rows['AppIconPickerSheet']['catalog']
projection=(src/'Projection.swift').read_text(encoding='utf8')
for key in ('CFBundleIcons','CFBundleIcons~ipad'):
    cfg=info[key]
    assert cfg['CFBundlePrimaryIcon']['CFBundleIconName']==app['primary']
    assert set(cfg['CFBundleAlternateIcons'])=={x['name'] for x in app['options']}-{app['primary']}
    for filename in cfg['CFBundlePrimaryIcon']['CFBundleIconFiles']:
        assert any(src.glob(filename+'*.png'))
for option in app['options']:
    assert option['preview'].encode()+b'\0' in catalog and option['preview'] in projection
assert projection.count('setAlternateIconName(')==1
audit = json.loads((out/'mapping.json').read_bytes())
assert set(rows)==set(audit)=={f.stem for f in (src/'Bodies').glob('*.swift')}
samples = json.loads((root/'Tools/views.json').read_bytes())
for s in samples:
    assert rows[s['view']]['getter']==s['address']
p = Parser(Language(tree_sitter_swift.language()))
swift = list(src.rglob('*.swift'))
assert len(swift)==len(rows)+14
core=(src/'CoreInbox.swift').read_text(encoding='utf8')
evidence=json.loads((out/'core-ui.json').read_bytes())
assert evidence['sha256']==report['sha256']
for name, fields in evidence['views'].items():
    assert all(rows[name][key]==val for key,val in fields.items())
assert 'CoreInbox()' in projection
assert scheme.find(".//EnvironmentVariable[@key='RECOVER_VIEW']").get('value')=='CoreUI'
for key in ('inbox.statusTiles','inbox.remoteControl.noDevices','remoteControl.trust.code',
            'remoteControl.sessions.list','remoteControl.sessions.offline','remoteControl.sessions.create',
            'remoteControl.conversation.waiting','composer.addContextButton','composer.modelButton','composer.sendButton'):
    assert key in evidence['stringOffsets'] and key in core+(src/'ComposerControls.swift').read_text(encoding='utf8'), key
for token in ['path.append(.chat(agent.id))','CoreConversation(agent: agent)','PasteAwareTextView(text: $agent.draft',
              'AttachmentPickerAdapter(files: files)','turns.append(PreviewTurn','agent.submit()','files.remove(item)']:
    assert token in core,token
assert not any(token in core for token in ['URLSession','APIConfiguration','ComposerRuntime'])
glyphs=re.findall(r'case (\w+) = "(.)"',(src/'CoreIcons.swift').read_text(encoding='utf8'))
assert len(glyphs)==len(set(g for _,g in glyphs))==26
assert all(icons['glyphs'][name]['outline']==g for name,g in glyphs)
print('Core UI: entry, local routes, composer,',len(glyphs),'glyphs,',len(evidence['stringOffsets']),'string offsets')
view_index=json.loads((src/'ViewIndex.json').read_bytes())
assert {v['name'] for v in view_index}==set(rows)
assert all(v['module']==rows[v['name']]['module'] and v['getter']==rows[v['name']].get('getter') for v in view_index)
for entry in ['AccountPanel','AgentDetails','WorkspacePanel','ReviewPanel','ComposerControls','VoicePanel']:
    assert entry+'(' in core and (src/(entry+'.swift')).exists(),entry
assert all(k in info for k in ('NSCameraUsageDescription','NSMicrophoneUsageDescription','NSSpeechRecognitionUsageDescription'))
assert 'PierreHost(patch: document.text)' in (src/'ReviewPanel.swift').read_text(encoding='utf8')
assert 'requiresOnDeviceRecognition = true' in (src/'VoicePanel.swift').read_text(encoding='utf8')
assert 'NSAppTransportSecurity' not in info
print('View index:',len(view_index),'nodes,',sum(len(v['children']) for v in view_index),'edges')
package=json.loads((out/'package-39475.json').read_bytes())
images=json.loads((out/'swift-types-39475.json').read_bytes())
originals={f['path']:f['sha256'] for f in package['files']}
main=next(image for image in images if image['path'].endswith('/cursor-ios'))
assert main['sha256']==report['sha256']
for image in images:
    assert originals[image['path']]==image['sha256']
    assert image['unresolved']==0 and image['records']==sum(len(t['records']) for t in image['types'])
    assert image['bodyRecords']==image['localOwners']==sum('bodyReferences' in item for item in image['types'])
    assert len({item['descriptor'] for item in image['types']})==image['uniqueDescriptors']
actual={item['descriptor']:item for item in main['types'] if item['projectedBody']}
assert len(actual)==len(rows)
for row in rows.values():
    obj=actual[row['descriptor']]
    assert obj['module']==row['module'] and obj['type'].split('.')[-1]==row['name']
    assert obj['bodyReferences']['offset']==row['typeOffset']
print('Original binaries:',len(images),'distinct descriptors:',sum(i['uniqueDescriptors'] for i in images),
      'associated Body records:',sum(i['bodyRecords'] for i in images),'matched projections:',len(actual))
symbols=json.loads((out/'ui-symbols-39475.json').read_bytes())
assert {t['sha256'] for t in symbols}=={t['sha256'] for t in images}
for record in symbols:
    assert all(int(address,16)>0 and symbol.startswith('_$s') for group in record['byOuterType'].values() for address,symbol in group)
print('UI symbols:',sum(len(g) for record in symbols for g in record['byOuterType'].values()))
# Cross-check the new routes against the original SwiftUI Body encodings and icon calls.
for owner, slots in {
    'InboxView':['ViewTitle','InboxStatusTileGrid','InboxProjectsSection','WorkspaceFolderCell','InboxRemoteControlRows','AvatarView','FloatingComposerModifier'],
    'InboxStatusTileGrid':['InboxTile','Grid'],
    'AgentsView':['ViewTitle','AgentSection','AgentCell'],
    'AgentSection':['SectionHeader','ForEach'],
    'FloatingComposerModifier':['Composer'],
}.items():
    assert all('['+name+']' in rows[owner]['encoding'] for name in slots),owner
for owner, offset, icon in [('InboxView','0xf44860','folderPlus'),('InboxView','0xf44a34','search'),
                            ('AgentsView','0xf050fc','listFilter'),('AgentsView','0xf052a4','search')]:
    assert sites[offset]['owner']==owner and sites[offset]['icon']==icon and sites[offset]['size']=='toolbar'
    assert f'CoreIcon.{icon}.image(22)' in core
for asset in ['BgChrome','BgElevated','IconBrand','IconYellow','IconMagenta','BorderTertiary','TextPrimary','TextTertiary','TextQuaternary']:
    assert any(site['asset']==asset for k in ('InboxView','InboxStatusTileGrid','InboxTile') for site in rows[k]['colors'])
    assert asset in core and asset.encode()+b'\0' in catalog
for token in ['All Agents','Needs Attention','Working','In Review','Open PR','No Changes','New Project','No Repo',
              'statusTile(.attention','statusTile(.working','statusTile(.review','showWaveform: home','if compact { restingBar }']:
    assert token in core,token
assert 'tile("Pinned"' not in core and 'tile("All"' not in core
print('Inbox and All Agents: original view graph, palette and toolbar glyphs verified')
api_settings=src/'APISettings.swift' 
assert api_settings.exists()
api_code=api_settings.read_text(encoding='utf8')
assert all(token in api_code for token in ['APIConfiguration', 'SecItemCopyMatching', 'APISettingsView', 'profile.apiSettings'])
runtime_code=(src/'ComposerRuntime.swift').read_text(encoding='utf8')
assert all(token in runtime_code for token in ['ComposerRuntime', 'slashCommands', 'mentionQuery', 'composer.sendButton'])
assert 'URLSession' not in runtime_code and 'URLRequest' not in runtime_code
for name,digest in json.loads((root/'Tools/pierre-hashes.json').read_bytes()).items():
    assert hashlib.sha256((src/(name+'.bin')).read_bytes()).hexdigest()==digest
assert 'PierreHost()' in (src/'Bodies/_PierreDiffBridge.swift').read_text(encoding='utf8')
assert 'LocalBinding(' in (src/'Bodies/PasteAwareTextView.swift').read_text(encoding='utf8')
for f in swift:
    data=f.read_bytes()
    assert not p.parse(data).root_node.has_error, f
    if f.stem in rows:
        mapping=audit[f.stem]
        row=rows[f.stem]
        functions=dict(re.findall(r'static func n(\d+)\(.*?\{\n(.*?)\n    }',data.decode(),re.S))
        for node,label in mapping['labels'].items():
            site=next(s for s in row['labels'] if s['at']==label['at'])
            assert all(site[k]==label[k] for k in ('kind','value'))
            assert json.dumps(label['value'],ensure_ascii=False) in functions[node]
            assert ('RECOVER_LABEL_ORDER' in functions[node])==(label['match']=='order')
        for node,style in mapping['styles'].items():
            assert style in functions[node] and style.split('(')[0] in row['encoding']
        for node,site in mapping['colors'].items():
            assert site in row['colors'] and site['asset'].encode()+b'\0' in catalog
            assert 'Color("'+site['asset']+'")' in functions[node]
        for node,binding in mapping['layout'].items():
            site=next(x for x in row['layout'] if x['at']==binding['at'])
            assert site['kind']==binding['kind'] and site['args']==binding['args']
            for key,value in binding['args'].items():
                term=str(value).lower() if type(value)==bool else str(value)
                assert term in functions[node], (f,node,key,term)
        for node,binding in audit[f.stem]['icons'].items():
            site=sites[binding['at']]
            assert site['owner']==f.stem and site['module']==rows[f.stem]['module']
            expr=data.decode().split('func n'+node+'(',1)[1].split('\n    }',1)[0]
            if 'image' in binding:
                assert site['image'] in expr
                if site['initializer']!='systemName': assert site['image'].encode()+b'\0' in catalog
            else:
                assert icons['glyphs'][site['icon']][site['style']] in expr and icons['font'] in expr
            assert ('RECOVER_ICON_ORDER' in expr)==(binding['match']=='order')
        assert set(re.findall(rb'\bn(\d+)\(c(?:\.withLibrary\(item\))?\)',data))=={str(i).encode() for i in range(1,audit[f.stem]['functions'])},f
        assert set(audit[f.stem]['links'])<=rows.keys()
        if '_ViewModifier_Content' in rows[f.stem]['encoding']:
            assert b'c.base' in data,f
assert 'FloatingComposerModifier' in audit['InboxView']['links']
assert 'Composer' in audit['FloatingComposerModifier']['links']
for name,patterns in {
    'Composer':['VStack(alignment: .center, spacing: 10.0)','ScrollView(.horizontal',
                'frame(width: 36.0, height: 6.0','RoundedRectangle(cornerRadius: 3.0).fill(Color("BgTertiary"))'],
    'MenuSections':['.padding(.bottom, 12.0)', '.padding(.top, 12.0)', 'VStack(alignment: .leading)'],
    'ViewTitle':['VStack(alignment: .leading, spacing: 4.0)','.padding(.top, 16.0)'],
    'InboxView':['.listStyle(.plain)', '.background(Color("BgChrome"))','.scrollIndicators(.hidden)']
}.items():
    code=(src/'Bodies'/f'{name}.swift').read_text(encoding='utf8')
    assert all(pattern in code for pattern in patterns),name
print('Layout, styles, colors:',[sum(len(v[k]) for v in audit.values()) for k in ('layout','styles','colors')])
def body(name):
    return (src/'Bodies'/f'{name}.swift').read_text(encoding='utf8')

def check_attachments():
    name='UnifiedComposerContextSheet'
    actions=rows[name]['contextActions']
    trigger=rows[name]['trigger']
    assert [trigger[k] for k in ('icon','style','size','accessibilityLabel')]==['plus','outline','base','Add context']
    assert '.accessibilityLabel("Add context")' in body('Composer')
    assert [x['key'] for x in actions]==['camera','allPhotos','videos','screenshots','files','mcpServer']
    assert rows[name]['attachmentKinds']==['image','document','video']
    code=body(name)
    funcs=dict(re.findall(r'static func n(\d+)\(_ c: Projection\) -> AnyView \{\n        (.*)',code))
    start=re.search(r'c\.withAction\(action\) \{ c in n(\d+)\(c\)',code)[1]
    for idx,record in enumerate(actions):
        node=start
        for _ in range(20):
            line=funcs[node]
            branch=re.fullmatch(r'\(c\.action\?\.index \?\? 0\) < (\d+) \? n(\d+)\(c\) : n(\d+)\(c\)',line)
            if branch:
                node=branch[2] if idx<int(branch[1]) else branch[3]
            elif 'Button(action:' in line:
                break
            else:
                node=re.fullmatch(r'n(\d+)\(c\)',line)[1]
        assert audit[name]['attachmentActions'][node]==record
        if record['key'] in ('allPhotos','videos','files'):
            assert 'choose("'+record['key']+'")' in line and '.disabled' not in line
        else:
            assert '.disabled(true)' in line
    assert 'ForEach(c.files?.items' in body('ComposerAttachmentsView')
    tile=body('AttachmentTile')
    assert all(s in tile for s in ['c.removeAttachment()', 'width: 80.0, height: 80.0','previewURL = c.item?.url','c.thumbnail()'])
    adapter=(src/'AttachmentAdapter.swift').read_text(encoding='utf8')
    assert all(s in adapter for s in ['.photosPicker(','.fileImporter(','.quickLookPreview('])
    assert 'URLSession' not in adapter
    print('Attachment menu: 6 verified branches, 3 local picker actions')
check_attachments()

for value in rows['InboxView']['titles']['values']:
    assert body('InboxView').count(json.dumps(value))>=2
assert 'withDraft(draft)' in body('Composer') and 'c.draft?.wrappedValue.isEmpty' in body('Composer')
assert 'c.draft.map { AnyView(PasteAwareTextView(text: $0, files: c.files)) }' in body('PasteAwareTextView')
editor=rows['PasteAwareTextView']['editor']
assert list(editor['paste'])==['generalPasteboard','hasImages','images','hasStrings']
assert editor['insets']==[3,0,0,0] and editor['identifier']=='composer.promptTextField'
adapter=(src/'AttachmentAdapter.swift').read_text(encoding='utf8')
for key,pc in editor['makeUIView'].items():
    if key.startswith('set'): assert adapter.count('// '+pc)==1
assert all(s in adapter for s in ['class ImagePasteTextView: UITextView', 'attachments.paste(images)',
    'super.paste(sender)', 'LocalAttachment(png: png)', 'view.textColor = UIColor(named: "TextPrimary")',
    'view.accessibilityIdentifier = "composer.promptTextField"', 'view.markedTextRange == nil'])
print('PasteAwareTextView: verified',sum(k.startswith('set') for k in editor['makeUIView']),'UIKit setters')
for name in ['Composer','FloatingComposerModifier']:
    assert json.dumps(rows[name]['placeholder']['value']) in body('Composer')
models=body('ModelsSheet')
msg=rows['ModelsSheet']['noResults']
assert json.dumps(msg['prefix'])+' + c.query + '+json.dumps(msg['suffix']) in models
assert 'c.render("MenuCell", title: "Auto"' in models and 'withQuery(query.wrappedValue)' in models
assert models.count('localizedCaseInsensitiveContains(c.query)')==2
assert 'c.render("MenuCell", title: "Acknowledgements"' in body('ProfileAccountActionsSection')
print('Constructor label bindings:',sum(len(r['labels']) for r in audit.values()))
targets=set()
for name in ('Composer','InboxView','AppIconPickerRow','UserProfileSheet','ProfileAccountActionsSection',
             'AppIconPickerSheet','CursorButton','AppIconTile','AppIconPreviewImage'):
    source=(src/'Bodies'/f'{name}.swift').read_text(encoding='utf8')
    functions=dict(re.findall(r'static func n(\d+)\(.*?\{\n(.*?)\n    }',source,re.S))
    def default_nodes(index):
        yield index
        expr=functions[index]
        children=re.findall(r'n(\d+)\(c\)',expr)
        if 'c.first(' in expr:
            children=children[:1] if ', true)' in expr else children[1:2]
        for child in children:
            yield from default_nodes(child)
    active=set(default_nodes('0'))
    visible='\n'.join(functions[i] for i in active)
    for token in {
        'UserProfileSheet':['c.render("ProfileAccountActionsSection"'],
        'ProfileAccountActionsSection':['c.render("AppIconPickerRow"'],
        'AppIconPickerSheet':['c.render("AppIconTile"', 'IconSession.options','c.iconState?.cancel()', 'title: "Done"'],
        'CursorButton':['c.iconState?.confirm()','c.title.map'],
        'AppIconTile':['c.chooseIcon()', 'c.render("AppIconPreviewImage"', 'c.iconSelected'],
        'AppIconPreviewImage':['c.option?.preview'],
    }.get(name,[]):
        assert token in visible,(name,token)
    for index,route in audit[name]['presentations'].items():
        assert any(all(p[k]==route[k] for k in ('action','field','target')) for p in rows[name]['presentations'])
        body=functions[index]
        dest=re.search(r'\.sheet\(isPresented: shown\) \{ n(\d+)\(c\)',body)
        assert dest and 'shown.wrappedValue = true' in body
        assert any('c.render("'+route['target']+'"' in functions[i] for i in default_nodes(dest[1]))
        if index in active: targets.add(route['target'])
    for site in rows[name].get('presentations',[]):
        assert site['target'] in targets
assert len(targets)==10
print('Static sheet paths:',sorted(targets))
print('Swift syntax:',len(swift),'matched addresses:',len(samples),'candidate text slots:',sum(len(v['candidateText']) for v in audit.values()))
print('Partial:', [k for k,v in audit.items() if v['partial']])
