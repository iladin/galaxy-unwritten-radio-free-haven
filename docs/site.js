// The dial: every station plays the mod's own recordings (lines.js, audio/), with static in between.
const STATIONS = [
  ["The wars", c => c.startsWith("war_") || c === "peace"],
  ["Captured", c => c.startsWith("sector_") || c.startsWith("station_captured") || c.startsWith("station_lost") || c.startsWith("station_destroyed")],
  ["Your wins", c => /^(kill_|streak_|ship_captured|mission_done|level_up|promoted|big_sale|rich_)/.test(c)],
  ["Your losses", c => /^(you_died|mission_failed|broke|demoted|boarding_lost|satellite_lost)/.test(c)],
  ["Quiet hours", c => /^(banter|station_id|enter_)/.test(c)],
  ["Requests", c => c.startsWith("callin_song_")],
].map(([name, test], i) => ({ name, at: 12 + i * 15.2, bag: [], lines: Object.entries(LINES).filter(([c]) => test(c)).flatMap(([, l]) => l) }));

const $ = id => document.getElementById(id), dial = $("dial"), hand = $("hand"), needle = $("needle");
let ctx, analyser, hiss, audio, pos = 4, current = null, typing;

function power() {
  if (ctx) return ctx.resume();
  ctx = new AudioContext();
  analyser = ctx.createAnalyser(); analyser.fftSize = 512; analyser.connect(ctx.destination);
  audio = new Audio(); ctx.createMediaElementSource(audio).connect(analyser);
  const buf = ctx.createBuffer(1, ctx.sampleRate * 2, ctx.sampleRate), d = buf.getChannelData(0);
  for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1;
  const src = ctx.createBufferSource(), f = ctx.createBiquadFilter(); src.buffer = buf; src.loop = true; f.type = "bandpass"; f.frequency.value = 1800; f.Q.value = .5;
  hiss = ctx.createGain(); hiss.gain.value = 0; src.connect(f).connect(hiss).connect(analyser); src.start();
  const data = new Uint8Array(analyser.fftSize);
  (function meter() {
    analyser.getByteTimeDomainData(data);
    let s = 0; for (const v of data) s += (v - 128) ** 2;
    needle.style.transform = `rotate(${Math.min(Math.sqrt(s / data.length) * 2.2, 64)}deg)`;
    requestAnimationFrame(meter);
  })();
}

function type(text, seconds) {
  clearInterval(typing);
  const line = $("line"), start = performance.now(), ms = Math.max(seconds * 780, 1);
  if (matchMedia("(prefers-reduced-motion:reduce)").matches) return line.textContent = text;
  line.textContent = "";
  typing = setInterval(() => {
    const n = Math.ceil(text.length * (performance.now() - start) / ms);
    line.textContent = text.slice(0, n);
    if (n >= text.length) clearInterval(typing);
  }, 40);
}

function play(st) {
  power(); hiss.gain.setTargetAtTime(0, ctx.currentTime, .05);
  if (!st.bag.length) st.bag = [...st.lines].sort(() => Math.random() - .5);
  const [text, file, sec] = st.bag.pop();
  current = st; mark();
  $("station").textContent = st.name;
  audio.src = `audio/${file}.mp3`; audio.play().catch(() => {});
  type(text, sec);
}

function mark() {
  STATIONS.forEach((s, i) => { keys.children[i].classList.toggle("on", s === current); $("band").children[i].classList.toggle("on", s === current); });
}

function tune(p, live) {
  pos = Math.max(0, Math.min(100, p)); hand.style.left = pos + "%"; dial.setAttribute("aria-valuenow", Math.round(pos));
  const near = STATIONS.reduce((a, b) => Math.abs(a.at - pos) < Math.abs(b.at - pos) ? a : b), off = Math.abs(near.at - pos);
  dial.setAttribute("aria-valuetext", off < 3 ? near.name : "Between stations");
  if (!live) return;
  power();
  if (off < 3) { if (current !== near) play(near); return; }
  if (current) { audio.pause(); clearInterval(typing); current = null; mark(); $("station").textContent = "Between stations"; $("line").textContent = "Kssshhhhh."; }
  hiss.gain.setTargetAtTime(.05, ctx.currentTime, .03);
}

const keys = $("keys");
STATIONS.forEach(s => {
  const b = document.createElement("button"); b.type = "button"; b.textContent = s.name;
  b.onclick = () => { tune(s.at); play(s); }; keys.append(b);
  const i = document.createElement("i"); i.style.left = s.at + "%"; $("band").append(i);
});
const at = e => { const r = dial.getBoundingClientRect(); return (e.clientX - r.left) / r.width * 100; };
dial.onpointerdown = e => { dial.setPointerCapture(e.pointerId); tune(at(e), true); };
dial.onpointermove = e => { if (dial.hasPointerCapture(e.pointerId)) tune(at(e), true); };
dial.onpointerup = () => { if (!current && hiss) hiss.gain.setTargetAtTime(.012, ctx.currentTime, .4); };
dial.onkeydown = e => { const d = { ArrowRight: 2, ArrowUp: 2, ArrowLeft: -2, ArrowDown: -2 }[e.key]; if (d) { e.preventDefault(); tune(pos + d, true); } };
$("power").onclick = () => { const s = current || STATIONS[Math.floor(Math.random() * STATIONS.length)]; tune(s.at); play(s); };
