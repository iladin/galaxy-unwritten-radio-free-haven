"""Checks the recordings by ear of a machine: writes down each one with Whisper and lists those that differ from the script.
  python tools/listen.py <whisper-server.exe> <model.bin>"""
import concurrent.futures as cf, difflib, json, re, subprocess, sys, time, urllib.request, uuid
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
lines = json.loads((ROOT/"tools/lines.json").read_text("utf-8"))
jobs = [(f"{c.lower()}_{i+1}", x) for c, v in lines.items() for i, x in enumerate(v)]
N = 3
ps = [subprocess.Popen([sys.argv[1], "-m", sys.argv[2], "--port", str(8801+k), "-t", "4", "-l", "en"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, cwd=Path(sys.argv[1]).parent) for k in range(N)]
norm = lambda s: re.sub(r"[^a-z0-9 ]", "", s.lower().replace("-", " ")).split()
def hear(k):
    out = []
    for name, text in jobs[k::N]:
        b = uuid.uuid4().hex
        wav = (ROOT/"mod/RadioFreeHaven/Sounds/Radio"/f"{name}.wav").read_bytes()
        body = (f'--{b}\r\nContent-Disposition: form-data; name="file"; filename="a.wav"\r\nContent-Type: audio/wav\r\n\r\n').encode()+wav+f'\r\n--{b}\r\nContent-Disposition: form-data; name="response_format"\r\n\r\njson\r\n--{b}--\r\n'.encode()
        rq = urllib.request.Request(f"http://127.0.0.1:{8801+k}/inference", body, {"Content-Type": f"multipart/form-data; boundary={b}"})
        got = json.loads(urllib.request.urlopen(rq, timeout=120).read())["text"].strip()
        out.append((difflib.SequenceMatcher(None, norm(text), norm(got)).ratio(), name, text, got))
    return out
try:
    for k in range(N):
        for _ in range(80):
            try: urllib.request.urlopen(f"http://127.0.0.1:{8801+k}/", timeout=2); break
            except OSError: time.sleep(.5)
    with cf.ThreadPoolExecutor(N) as ex: res = sorted(sum(ex.map(hear, range(N)), []))
finally:
    for p in ps: p.terminate()
print("lines", len(res), "mean match", round(sum(r[0] for r in res)/len(res), 3))
for r in res:
    if r[0] < .9: print(f"{r[0]:.2f} {r[1]}\n   said  {r[2]}\n   heard {r[3]}")
