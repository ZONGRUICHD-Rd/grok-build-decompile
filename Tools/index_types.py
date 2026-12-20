"""Static reflection inventory for the main application and its WidgetKit extension.
Reads names, not instance data. Offsets are relative to each Mach-O, never VM addresses.
"""
from collections import Counter
from pathlib import Path
import json,hashlib,struct
root=Path(__file__).resolve().parents[1]
out=root/'Recovered'
source=root/'.build'/'source-39475'
manifest=json.loads((out/'package-39475.json').read_bytes())
view_index=json.loads((out/'Recovered'/'ViewIndex.json').read_bytes())
body_descriptors={v['descriptor'] for v in json.loads((out/'bodies.json').read_bytes())['views']}
known={(v['module'],v['name']) for v in view_index}

def scan(entry):
    data=(source/entry['path']).read_bytes()
    assert hashlib.sha256(data).hexdigest()==entry['sha256']
    def number(pos):
        if not 0 <= pos <= len(data)-4: raise ValueError
        return struct.unpack_from('<i',data,pos)[0]
    def rel(pos):
        return pos+number(pos)
    def string(pos):
        if pos<0:raise ValueError
        end=data.find(b'\0',pos,pos+1024)
        if end<pos:raise ValueError
        return data[pos:end].decode()
    sections={}
    cmd=32
    for _ in range(number(16)):
        if number(cmd)==25:
            for i in range(number(cmd+64)):
                record=cmd+72+80*i
                key=data[record:record+16].rstrip(b'\0').decode()
                if key.startswith('__swift5_'):
                    sections[key]=(number(record+48),number(record+40))
        cmd+=number(cmd+4)
    start,length=sections['__swift5_types']
    kinds={16:'class',17:'struct',18:'enum'}
    counts=Counter()
    entries=[]
    locations={}
    unresolved=0
    for pos in range(start,start+length,4):
        try:
            desc=rel(pos)
            if desc in locations:
                locations[desc].append(hex(pos))
                continue
            kind=number(desc)&31
            if kind not in kinds: raise ValueError
            name=string(rel(desc+8))
            parent=desc
            components=[]
            for _ in range(32):
                if not number(parent+4):raise ValueError
                parent=rel(parent+4)
                if parent&1:
                    # Indirect context reference. In these two images the low bits of
                    # each local chained rebase give its image-relative offset.
                    value=struct.unpack_from('<Q',data,parent-1)[0]
                    if value>>63:raise ValueError
                    parent=value&0xffffffff
                tag=number(parent)&31
                if tag==0:
                    module=string(rel(parent+8))
                    if not module.isidentifier():raise ValueError
                    break
                if tag in kinds:
                    components.append(string(rel(parent+8)))
            else:raise ValueError


            fields=[]
            if number(desc+16):
                table=rel(desc+16)
                stride,count=struct.unpack_from('<HI',data,table+10)
                if stride>=12 and count<=4096:
                    for i in range(count):
                        fields.append(string(rel(table+24+i*stride)))
            locations[desc]=[hex(pos)]
            counts[module]+=1
            entries.append(dict(module=module,type='.'.join(components[::-1]+[name]),kind=kinds[kind],
                             descriptor=hex(desc),records=locations[desc],projectedBody=(entry["path"].endswith("/cursor-ios") and hex(desc) in body_descriptors),fields=fields))
        except (ValueError,struct.error):
            unresolved+=1
    # Inventory every associated type named Body, including the WidgetKit executable.
    # Keep symbolic references, rather than guessing a conditional branch or parameter.
    by_offset={int(e['descriptor'],16):e for e in entries}
    def symbol(pos):
        address=rel(pos+1)
        if data[pos]==1: return address
        if data[pos]==2:
            value=struct.unpack_from('<Q',data,address)[0]
            if not value>>63: return value&0xffffffff
        return None
    start,size=sections['__swift5_assocty']
    pos=start
    body_count=0
    resolved_bodies=0
    while pos<start+size:
        count,stride=struct.unpack_from('<II',data,pos+8)
        assert stride>=8 and pos+16+stride*count<=start+size
        for i in range(count):
            item=pos+16+stride*i
            if string(rel(item))!='Body':continue
            body_count+=1
            owner=by_offset.get(symbol(rel(pos)))
            if not owner: continue
            resolved_bodies+=1
            target=rel(item+4)
            refs=[]
            cursor=target
            while data[cursor]:
                token=data[cursor]
                if 1<=token<=23:
                    if token in (1,2):
                        ref=by_offset.get(symbol(cursor))
                        if ref:refs.append(ref['module']+'.'+ref['type'])
                    cursor+=5
                elif 24<=token<=31:cursor+=9
                else:cursor+=1
            owner['bodyReferences']=dict(offset=hex(target),length=cursor-target,localTypes=refs)
        pos+=16+count*stride
    assert pos==start+size
    print('Body associated types:',body_count,'local owners:',resolved_bodies)
    print(entry['path'].split('/')[-1],length//4,'records,',len(entries),'resolved,',sum(len(e['fields']) for e in entries),'field names,',unresolved,'unresolved')
    return dict(path=entry['path'],sha256=entry['sha256'],records=length//4,uniqueDescriptors=len(entries),
        modules=dict(counts.most_common()),bodyRecords=body_count,localOwners=resolved_bodies,unresolved=unresolved,types=entries)
records=[scan(entry) for entry in manifest['files'] if entry['path'].endswith(('/cursor-ios','/cursor_activity_widget'))]
assert len(records)==2
(out/'swift-types-39475.json').write_text(json.dumps(records,ensure_ascii=False,indent=1)+'\n',encoding='utf8',newline='\n')
