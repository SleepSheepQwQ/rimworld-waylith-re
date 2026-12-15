import json,os,re,subprocess,urllib.request,urllib.error,xml.etree.ElementTree as ET
TOKEN=subprocess.check_output(['gh','auth','token'],text=True).strip()
rows=[json.loads(l) for l in open('tree_scan.jsonl')]
# need full tree paths again; fetch only repos with loadfolders
def get(url):
    req=urllib.request.Request(url,headers={'Authorization':f'Bearer {TOKEN}','User-Agent':'hermes-re'})
    with urllib.request.urlopen(req,timeout=60) as r: return r.read()
out=[]
for r in rows:
    if not r.get('loadfolders'): continue
    repo=r['repo']; branch=r['branch']
    tree=json.loads(get(f'https://api.github.com/repos/{repo}/git/trees/{branch}?recursive=1'))
    paths=[x['path'] for x in tree.get('tree',[]) if x.get('type')=='blob']
    for lf in r['loadfolders']:
        d=os.path.dirname(lf)
        try:
            raw=get(f'https://raw.githubusercontent.com/{repo}/{branch}/{lf}').decode('utf-8-sig','replace')
        except Exception as e:
            out.append({'repo':repo,'lf':lf,'error':str(e)}); continue
        try:
            root=ET.fromstring(raw)
        except Exception as e:
            out.append({'repo':repo,'lf':lf,'error':'xml '+str(e)}); continue
        folders=[]
        for ver in root:
            for li in ver:
                if li.tag.lower()=='li':
                    folders.append((ver.tag, (li.text or '').strip(), dict(li.attrib)))
        # textures directly under mod root d/Textures
        prefix=(d+'/' if d else '')
        root_tex=[p for p in paths if p.startswith(prefix+'Textures/')]
        # textures under any version folder
        has_root_entry=any(t.strip() in ('/','\\','.','') for _,t,_ in folders)
        out.append({'repo':repo,'lf':lf,'dir':d,'nfolders':len(folders),'folders':folders[:20],
                    'root_tex':len(root_tex),'has_root_entry':has_root_entry,
                    'root_tex_sample':root_tex[:3]})
json.dump(out,open('loadfolders_scan.json','w'),indent=1)
print('done',len(out))
