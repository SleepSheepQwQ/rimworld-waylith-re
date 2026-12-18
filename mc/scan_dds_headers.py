import json,urllib.request,concurrent.futures,time,struct
files=json.load(open('dds_files.json'))
def get(x):
    u=f"https://raw.githubusercontent.com/{x['repo']}/{x['branch']}/{urllib.parse.quote(x['path'])}"
    req=urllib.request.Request(u,headers={'Range':'bytes=0-255','User-Agent':'hermes-re'})
    for a in range(4):
        try:
            r=urllib.request.urlopen(req,timeout=45)
            return x,r.read(256)
        except Exception as e:
            if a==3: return x,None
            time.sleep(1+a)
import urllib.parse
out=open('dds_headers.jsonl','w')
with concurrent.futures.ThreadPoolExecutor(max_workers=10) as ex:
    for i,(x,b) in enumerate(ex.map(get,files)):
        rec=dict(x)
        if b and len(b)>=128:
            magic=struct.unpack_from('<I',b,0)[0]
            size=struct.unpack_from('<I',b,4)[0]
            flags=struct.unpack_from('<I',b,8)[0]
            h=struct.unpack_from('<I',b,12)[0]
            w=struct.unpack_from('<I',b,16)[0]
            mips=struct.unpack_from('<I',b,28)[0]
            pf=struct.unpack_from('<IIII',b,76)  # size, flags, fourcc, rgbbits
            fourcc=pf[2]
            rec.update({'ok':True,'magic':hex(magic),'size':size,'flags':hex(flags),'w':w,'h':h,'mips':mips,'pfflags':hex(pf[1]),'fourcc':hex(fourcc),'fourcc_s':struct.pack('<I',fourcc).decode('latin1'),'rgbbits':pf[3]})
            if fourcc==0x30315844 and len(b)>=148:
                dxgi=struct.unpack_from('<I',b,128)[0]
                rec['dxgi']=dxgi
        else:
            rec.update({'ok':False,'len':len(b) if b else 0})
        out.write(json.dumps(rec)+'\n'); out.flush()
        if i%100==0: print(i,x['repo'],rec.get('fourcc_s'),flush=True)
out.close(); print('done')
