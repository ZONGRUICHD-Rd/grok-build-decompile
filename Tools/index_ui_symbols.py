"""Index declared Swift code symbols by their *outer* type, without claiming execution coverage."""
from pathlib import Path
import struct,json,hashlib,re
root=Path(__file__).resolve().parents[1]
out=root/'Recovered'
types=json.loads((out/'swift-types-39475.json').read_bytes())
results=[]
for image in types:
    b=(root/'.build/source-39475'/image['path']).read_bytes()
    assert hashlib.sha256(b).hexdigest()==image['sha256']
    c=32
    for i in range(struct.unpack_from('<I',b,16)[0]):
        kind,size=struct.unpack_from('<II',b,c)
        if kind==2:
            table,nsyms,strings,_=struct.unpack_from('<IIII',b,c+8)
        c+=size
    groups={t['module']+'.'+t['type'].split('.')[0]:[] for t in image['types'] if t.get('bodyReferences')}
    modules={k.split('.')[0] for k in groups}
    prefixes=tuple(f'_$s{len(name)}{name}'.encode() for name in modules)
    first=re.compile(rb'_\$s[0-9]+([a-zA-Z_]+)([0-9]+)')
    for pos,flags,section,_,address in struct.iter_unpack('<IBBHQ',memoryview(b)[table:table+nsyms*16]):
        start=strings+pos
        if section!=1 or flags&0xe0 or not b.startswith(prefixes,start):continue
        m=first.match(b,start)
        if not m:continue
        size=int(m[2])
        name=m[1].decode()+'.'+b[m.end():m.end()+size].decode('utf8','replace')
        if name in groups:
            groups[name].append([hex(address),b[start:b.index(b'\0',start)].decode('utf8','replace')])
    results.append(dict(path=image['path'],sha256=image['sha256'],byOuterType=groups))
    print(image['path'].split('/')[-1],sum(map(len,groups.values())),'symbols in',sum(bool(g) for g in groups.values()),'outer types')
(out/'ui-symbols-39475.json').write_text(json.dumps(results,ensure_ascii=False,separators=(',',':')),encoding='utf8',newline='\n')
views=json.loads((out/'Recovered/ViewIndex.json').read_bytes())
rows=json.loads((out/'bodies.json').read_bytes())['views']
lookup={e['name']:e for e in views}
tmap={t['descriptor']:t for t in types[0]['types']}
lines=['# 39475 界面结构索引','',
'点击组件名打开生成的 Swift 文件。文件偏移指向原主程序的类型描述符。getter 是已定位的 Body 虚拟地址。空值表示未定位。字段来自类型反射，子组件来自生成树。','',
'ui-symbols-39475.json 保存按外层 Swift 类型匹配的代码符号和虚拟地址，包含部分编译器生成函数。匹配结果不代表实际调用路径。','']
for module in sorted(set(e['module'] for e in rows)):
    lines+=['## '+module,'','| 组件 | 描述符 | getter | 字段数 | 子组件数 |','|---|---|---|---:|---:|']
    for r in sorted((e for e in rows if e['module']==module),key=lambda e:e['name']):
        n=r['name']
        t=tmap[r['descriptor']]
        lines.append(f"| [{n}](Recovered/Bodies/{n}.swift) | {r['descriptor']} | {r.get('getter') or '—'} | {len(t['fields'])} | {len(lookup[n]['children'])} |")
    lines+=['']
lines+=['## WidgetKit 扩展','','以下类型仅提取元数据，未编译进主应用。','','| 类型 | 描述符 | Body 编码偏移 |','|---|---|---|']
for t in types[1]['types']:
    if 'bodyReferences' in t and t['module']=='CursorActivityWidgetExtension':
        lines.append(f"| {t['type']} | {t['descriptor']} | {t['bodyReferences']['offset']} |")
(out/'VIEW-EVIDENCE.md').write_text('\n'.join(lines)+'\n',encoding='utf8',newline='\n')
