import json,urllib.request,zipfile,io,sys,os
d=json.load(urllib.request.urlopen("https://pypi.org/pypi/segno/json"))
u=[f["url"] for f in d["urls"] if f["filename"].endswith(".whl")][0]
zipfile.ZipFile(io.BytesIO(urllib.request.urlopen(u).read())).extractall("/tmp/segno_lib")
sys.path.insert(0,"/tmp/segno_lib");import segno
link=open("/root/shadowrocket-xhttp.txt").read().strip()
segno.make(link,error="m").save("/root/xhttp-qr.png",scale=8,border=2)
os.chmod("/root/xhttp-qr.png",0o600);print("QR_DONE",os.path.getsize("/root/xhttp-qr.png"))
