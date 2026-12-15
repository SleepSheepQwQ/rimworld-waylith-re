import json,subprocess,urllib.request,urllib.parse,re,os,collections,time
TOKEN=subprocess.check_output(['gh','auth','token'],text=True).strip()
rows=[json.loads(l) for l in open('topic_scan.jsonl')]
repos=sorted(set(x['repo'] for x in json.load(open('dds_files.json'))))
selected=[]
for repo in repos:
    r=next(x for x in rows if x['repo']==repo)
    url=f"https://api.github.com/repos/{repo}/git/trees/{r['branch']}?recursive=1"
    req=urllib.request.Request(url,headers={'Authorization':f'Bearer {TOKEN}','User-Agent':'hermes-re'})
    d=json.load(urllib.request.urlopen(req,timeout=60))
    bases={}
    for x in d.get('tree',[]):
        p=x['path']
        if x.get('type')!='blob': continue
        m=re.search(r'(?i)(?:^|/)Textures/(.+)$',p)
        if not m: continue
        rel=m.group(1); root,ext=os.path.splitext(rel)
        if ext.lower() in ('.png','.dds'):
            bases.setdefault(root.lower(),{})[ext.lower()]=p
    n=0
    for b,es in bases.items():
        if '.dds' in es and '.png' in es and 'icon' not in b and n<2:
            selected.append((repo,r['branch'],es['.dds'],es['.png'])); n+=1
        if n>=2: break
print('selected',len(selected))
def commit(repo,branch,path):
    u=f"https://api.github.com/repos/{repo}/commits?path={urllib.parse.quote(path)}&per_page=1"
    req=urllib.request.Request(u,headers={'Authorization':f'Bearer {TOKEN}','User-Agent':'hermes-re'})
    try:
        d=json.load(urllib.request.urlopen(req,timeout=45))
        return d[0]['commit']['committer']['date'] if d else None
    except Exception as e: return None
out=[]
for repo,branch,dds,png in selected:
    cd=commit(repo,branch,dds); cp=commit(repo,branch,png)
    out.append({'repo':repo,'dds':dds,'png':png,'dds_date':cd,'png_date':cp,'png_newer':bool(cp and cd and cp>cd)})
    print(repo,cd,cp,'PNG_NEWER' if out[-1]['png_newer'] else '')
json.dump(out,open('commit_pairs.json','w'),indent=1)
print('png newer',sum(1 for x in out if x['png_newer']),'of',len(out))
