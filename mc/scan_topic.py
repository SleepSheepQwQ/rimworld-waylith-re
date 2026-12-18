import json,re,subprocess,urllib.request,urllib.error,concurrent.futures,os,time,sys
TOKEN=subprocess.check_output(['gh','auth','token'],text=True).strip()
rows=json.load(open('repos_topic.json'))
print('repos',len(rows),flush=True)
def fetch(repo,branch):
    url=f'https://api.github.com/repos/{repo}/git/trees/{branch}?recursive=1'
    req=urllib.request.Request(url,headers={'Authorization':f'Bearer {TOKEN}','Accept':'application/vnd.github+json','User-Agent':'hermes-re'})
    for attempt in range(5):
        try:
            with urllib.request.urlopen(req,timeout=90) as r:
                return json.load(r)
        except urllib.error.HTTPError as e:
            if e.code in (403,429):
                time.sleep(3*(attempt+1)); continue
            return {'error':f'HTTP {e.code}'}
        except Exception as e:
            time.sleep(1+attempt)
    return {'error':'failed'}
def work(r):
    repo=r['repo']; branch=r['branch']
    d=fetch(repo,branch)
    if 'tree' not in d:
        return {'repo':repo,'error':d.get('error','no tree'),'truncated':d.get('truncated'), 'stars':r['stars']}
    paths=[x['path'] for x in d['tree'] if x.get('type')=='blob']
    tex=[]
    for p in paths:
        m=re.search(r'(?i)(?:^|/)Textures/(.+)$',p)
        if m: tex.append((p,m.group(1)))
    exts={}
    for p,rel in tex:
        e=os.path.splitext(rel)[1].lower(); exts[e]=exts.get(e,0)+1
    bases={}
    for p,rel in tex:
        root,ext=os.path.splitext(rel)
        bases.setdefault(root.lower(),set()).add(ext.lower())
    dds_shadow=[]; multi=[]; jpeg_dds=[]
    for b,es in bases.items():
        if '.dds' in es:
            if es & {'.png','.jpg','.psd'}: dds_shadow.append(b)
            if '.jpeg' in es: jpeg_dds.append(b)
        nondds=[e for e in es if e!='.dds']
        if len(nondds)>=2: multi.append((b,sorted(nondds)))
    lf=[p for p in paths if p.lower().endswith('loadfolders.xml')]
    return {'repo':repo,'branch':branch,'tree_n':len(paths),'truncated':d.get('truncated',False),
            'tex_n':len(tex),'exts':exts,'dds_shadow':dds_shadow,'jpeg_dds':jpeg_dds,
            'multi':multi,'loadfolders':lf,'size_kb':r['size'],'stars':r['stars']}
out=open('topic_scan.jsonl','w')
with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
    for i,r in enumerate(ex.map(work,rows)):
        out.write(json.dumps(r)+'\n'); out.flush()
        if i%25==0: print(i,r['repo'],r.get('tex_n'),r.get('error',''),flush=True)
out.close(); print('done')
