import json,uuid,secrets,os,urllib.parse
uid=str(uuid.uuid4());path="/"+secrets.token_hex(8);dom="sg-xhttp.go.altare.global"
cfg={"log":{"loglevel":"warning"},"inbounds":[{"tag":"xhttp-in","listen":"0.0.0.0","port":26188,"protocol":"vless",
"settings":{"clients":[{"id":uid}],"decryption":"none"},"streamSettings":{"network":"xhttp","security":"none",
"xhttpSettings":{"path":path,"mode":"packet-up"}}}],"outbounds":[{"protocol":"freedom","tag":"direct"}]}
open("/root/xray/xhttp.json","w").write(json.dumps(cfg,indent=2));os.chmod("/root/xray/xhttp.json",0o600)
q=urllib.parse.urlencode({"encryption":"none","security":"tls","sni":dom,"type":"xhttp","host":dom,"path":path,"mode":"packet-up"})
open("/root/shadowrocket-xhttp.txt","w").write("vless://"+uid+"@"+dom+":443?"+q+"#sg-xhttp\n")
os.chmod("/root/shadowrocket-xhttp.txt",0o600);print("MADE_XHTTP")
