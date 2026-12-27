"""Records the DJ's lines and writes the mod's sounds, its line table and the website's copies.

  python tools/voice.py synth     speaks new or changed lines of tools/lines.json (Kokoro, in Unsloth Studio's audio.cpp server)
  python tools/voice.py mix       radio sound, jingles, .wav for the mod, .mp3 for the site, Scripts/lines.lua

Needs numpy, scipy and soundfile. AUDIOCPP names another audiocpp_server.exe.
"""
import concurrent.futures as cf, hashlib, io, json, os, subprocess, sys, time, urllib.request
from pathlib import Path
import numpy as np, soundfile as sf
from scipy.signal import butter, sosfilt, resample_poly

ROOT = Path(__file__).resolve().parent.parent
MOD = ROOT / "mod" / "RadioFreeHaven"
RAW = ROOT / "raw"
VOICE, SPEED, SR = "am_fenrir", 1.06, 16000
LINES = json.loads((ROOT / "tools" / "lines.json").read_text("utf-8"))
SERVER = os.environ.get("AUDIOCPP", str(Path.home() / ".unsloth/audio.cpp/audiocpp_server.exe"))


def items():
    for cue, lines in LINES.items():
        for i, text in enumerate(lines):
            yield cue, i, text


def raw_path(text):
    return RAW / (hashlib.sha1(f"{VOICE}|{SPEED}|{text}".encode()).hexdigest()[:16] + ".wav")


def synth(workers=4):
    RAW.mkdir(exist_ok=True)
    todo = [t for _, _, t in items() if not raw_path(t).exists()]
    if not todo:
        return print("nothing new to say")
    ports = [8791 + i for i in range(min(workers, len(todo)))]
    procs = [subprocess.Popen([SERVER, "--model", str(ROOT / "models/kokoro-82m-q8_0.gguf"), "--family", "kokoro_tts",
                               "--model-id", "kokoro", "--task", "tts", "--backend", "cpu", "--threads", "3",
                               "--port", str(p), "--no-ui"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL) for p in ports]
    try:
        for p in ports:
            for _ in range(60):
                try:
                    urllib.request.urlopen(f"http://127.0.0.1:{p}/v1/models", timeout=2); break
                except OSError:
                    time.sleep(.5)

        def run(k):
            for text in todo[k::len(ports)]:
                body = json.dumps({"model": "kokoro", "voice": VOICE, "input": text, "speed": SPEED, "seed": 7,
                                   "response_format": "wav"}).encode()
                rq = urllib.request.Request(f"http://127.0.0.1:{ports[k]}/v1/audio/speech", body, {"Content-Type": "application/json"})
                data = urllib.request.urlopen(rq, timeout=120).read()
                sf.read(io.BytesIO(data))
                raw_path(text).write_bytes(data)
        with cf.ThreadPoolExecutor(len(ports)) as ex:
            list(ex.map(run, range(len(ports))))
    finally:
        for p in procs:
            p.terminate()
    print("spoke", len(todo), "lines")


# ---- sounds made here from scratch ----
rng = np.random.default_rng(1977)
def t(sec): return np.arange(int(sec * SR)) / SR
def env(n, a=.004, d=.25): x = np.arange(n) / SR; return np.minimum(x / a, 1) * np.exp(-x / d)
def bp(x, lo, hi, order=3): return sosfilt(butter(order, [lo, hi], "band", fs=SR, output="sos"), x)
def noise(sec, lo=500, hi=5000): return bp(rng.standard_normal(int(sec * SR)), lo, hi)

def note(freq, sec, kind="organ", d=.25):
    x = t(sec)
    if kind == "organ": y = sum(np.sin(2*np.pi*freq*k*x) / k for k in (1, 2, 3, 4))
    elif kind == "saw": y = sum(np.sin(2*np.pi*freq*k*x + k) / k for k in range(1, 9))
    else: y = np.sin(2*np.pi*freq*x + 2*np.sin(2*np.pi*freq*2*x) * np.exp(-x/.08))
    return y * env(len(x), d=d) * np.minimum((sec - x) / .01, 1)

def tune(seq, step, kind, d=.25, base=220.):
    out = np.zeros(int((len(seq) + 1) * step * SR))
    for i, s in enumerate(seq):
        for semi in (s if isinstance(s, tuple) else (s,)):
            if semi is None: continue
            y = note(base * 2 ** (semi / 12), step * 1.6, kind, d)
            a = int(i * step * SR); y = y[:len(out) - a]; out[a:a+len(y)] += y
    return .16 * out / (np.abs(out).max() + 1e-9) * 2

def tuning():
    """The dial finding the station: a burst of static with a falling whistle."""
    x = t(.42); y = .10 * noise(.42) + .05 * np.sin(2*np.pi*(1900*x - 1700*x**2))
    return y * np.minimum(x / .03, 1) * np.minimum((.42 - x) / .12, 1)

def head(kind):
    if kind == "news": return np.concatenate([tuning(), tune([12, 12, 12, 19], .13, "bell", .16, 330.)])
    if kind == "id": return np.concatenate([tuning(), tune([0, 7, 10, 12, (12, 16, 19)], .16, "saw", .3)])
    return tuning()

def tail(kind):
    if kind == "sad": return tune([7, 6, 5, (4, -8)], .34, "saw", .5)
    if kind == "static": x = noise(1.6) * .12; return x * np.linspace(1, .2, len(x))
    if kind == "fast": return tune([0, 3, 5, 7, 10, 12, 10, 7, 5, 3, 0, 3, 7, 12, 15, 19, 24, 12], .045, "saw", .07, 330.)
    if kind == "slow": return tune([0, 3, 7, 12, 10, 7, (5, 8), (3, 7), (0, 7)], .5, "bell", .9)
    if kind == "dirty":
        y = tune([0, 0, 12, 0, 6, 5, 3, 0, 0, 12, 0, 6, 8, 6, (0, 7, 12)], .19, "saw", .22, 110.)
        return .3 * np.tanh(9 * y)
    return np.zeros(int(.1 * SR))

NEWS = ("war_", "peace", "sector_", "station_captured", "station_lost", "station_destroyed")
def kinds(cue):
    h = "id" if cue in ("intro", "station_id", "welcome_back") else "news" if cue.startswith(NEWS) else "dial"
    return h, {"enlisted": "sad", "station_destroyed_yours": "static", "callin_song_1": "fast",
               "callin_song_2": "slow", "callin_song_3": "dirty"}.get(cue)


def radio(x):
    x = bp(x, 170, 5600)
    x = x / (np.abs(x).max() + 1e-9)
    # compressor: follow the level, squeeze what is above it
    lvl = np.sqrt(sosfilt(butter(1, 12, fs=SR, output="sos"), x * x).clip(1e-7))
    x = x * (np.maximum(lvl, .05) / .12) ** -.55
    x = np.tanh(1.5 * x / (np.percentile(np.abs(x), 99.5) + 1e-9))
    return .62 * x


def mix():
    snd, web = MOD / "Sounds/Radio", ROOT / "docs/audio"
    snd.mkdir(parents=True, exist_ok=True); web.mkdir(parents=True, exist_ok=True)
    keep, lua, site, total = set(), ["-- Written by tools/voice.py from tools/lines.json: what the DJ says, and the recording of it.", "LINES = {"], {}, 0
    for cue, lines in LINES.items():
        lua.append(f" {cue} = {{"); site[cue] = []
        for i, text in enumerate(lines):
            x, sr = sf.read(raw_path(text))
            x = resample_poly(x, SR, sr)
            loud = np.flatnonzero(np.abs(x) > .01); x = x[max(loud[0] - 400, 0):loud[-1] + 1600]
            h, tl = kinds(cue)
            y = np.concatenate([head(h), radio(x), tail(tl), tuning()[::-1] * .5])
            y = np.clip(y + .006 * noise(len(y) / SR + .01)[:len(y)], -.95, .95)
            name = f"{cue.lower()}_{i + 1}"; keep.add(name)
            sf.write(snd / f"{name}.wav", y, SR, subtype="PCM_16")
            sf.write(web / f"{name}.mp3", y, SR)
            total += len(y) / SR
            lua.append(f'  {{ {json.dumps(text)}, "Sounds/Radio/{name}.wav" }},'); site[cue].append([text, name, round(len(y) / SR, 1)])
        lua.append(" },")
    lua.append("}")
    (MOD / "Scripts/lines.lua").write_text("\n".join(lua) + "\n", "utf-8", newline="\n")
    (ROOT / "docs/lines.js").write_text("const LINES = " + json.dumps(site, indent=0) + ";\n", "utf-8", newline="\n")
    for d, ext in ((snd, "wav"), (web, "mp3")):
        for f in d.glob("*." + ext):
            if f.stem not in keep: f.unlink()
    print(len(keep), "lines,", round(total / 60, 1), "minutes,", round(sum(f.stat().st_size for f in snd.glob("*.wav")) / 1e6, 1), "MB")


if __name__ == "__main__":
    {"synth": synth, "mix": mix}[sys.argv[1]]()
