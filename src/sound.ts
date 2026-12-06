// Procedural ambience + SFX (WebAudio). Ambient "beds" crossfade between scenes.
// Music and SFX have their own volume on top of the arcade-wide master/mute.
import { audio, store, isMuted } from './kit/kit';

export const BEDS = ['wind', 'rain', 'drone', 'night', 'city', 'sea', 'fire', 'hum', 'tension', 'silence'] as const;
export type Bed = (typeof BEDS)[number];

const vol = () => store.get('ta:vol', { music: 0.6, sfx: 0.8 });
export const setVolumes = (v: { music: number; sfx: number }) => {
  store.set('ta:vol', v);
  if (bedBus) bedBus.gain.value = v.music;
};
export const getVolumes = vol;

let bedBus: GainNode | null = null;
let current: { name: Bed; out: GainNode; stop: () => void } | null = null;

function noiseBuffer(ctx: AudioContext, seconds = 2, brown = false): AudioBuffer {
  const len = ctx.sampleRate * seconds;
  const buf = ctx.createBuffer(1, len, ctx.sampleRate);
  const d = buf.getChannelData(0);
  let last = 0;
  for (let i = 0; i < len; i++) {
    const white = Math.random() * 2 - 1;
    if (brown) {
      last = (last + 0.02 * white) / 1.02;
      d[i] = last * 3.5;
    } else d[i] = white;
  }
  return buf;
}

function loopNoise(ctx: AudioContext, brown = false): AudioBufferSourceNode {
  const s = ctx.createBufferSource();
  s.buffer = noiseBuffer(ctx, 3, brown);
  s.loop = true;
  return s;
}

function lfo(ctx: AudioContext, rate: number, depth: number, target: AudioParam): OscillatorNode {
  const o = ctx.createOscillator();
  const g = ctx.createGain();
  o.frequency.value = rate;
  g.gain.value = depth;
  o.connect(g).connect(target);
  o.start();
  return o;
}

function build(name: Bed, ctx: AudioContext, out: GainNode): () => void {
  const nodes: AudioScheduledSourceNode[] = [];
  const timers: number[] = [];
  const start = <T extends AudioScheduledSourceNode>(n: T) => (n.start(), nodes.push(n), n);
  const filt = (type: BiquadFilterType, f: number, q = 0.7) => {
    const b = ctx.createBiquadFilter();
    b.type = type;
    b.frequency.value = f;
    b.Q.value = q;
    return b;
  };
  const mod = (rate: number, depth: number, target: AudioParam) => nodes.push(lfo(ctx, rate, depth, target));
  const every = (ms: number, jitter: number, fn: () => void) => {
    const tick = () => {
      fn();
      timers.push(window.setTimeout(tick, ms + Math.random() * jitter));
    };
    timers.push(window.setTimeout(tick, Math.random() * ms));
  };
  const blip = (freq: number, dur: number, gain: number, type: OscillatorType = 'sine', slide?: number) => {
    const o = ctx.createOscillator();
    const g = ctx.createGain();
    o.type = type;
    o.frequency.value = freq;
    if (slide) o.frequency.exponentialRampToValueAtTime(slide, ctx.currentTime + dur);
    g.gain.setValueAtTime(0.0001, ctx.currentTime);
    g.gain.exponentialRampToValueAtTime(gain, ctx.currentTime + 0.01);
    g.gain.exponentialRampToValueAtTime(0.0001, ctx.currentTime + dur);
    o.connect(g).connect(out);
    o.start();
    o.stop(ctx.currentTime + dur + 0.05);
  };

  switch (name) {
    case 'wind': {
      const n = start(loopNoise(ctx));
      const f = filt('bandpass', 500, 1.2);
      const g = ctx.createGain();
      g.gain.value = 0.35;
      mod(0.07, 350, f.frequency);
      mod(0.11, 0.15, g.gain);
      n.connect(f).connect(g).connect(out);
      break;
    }
    case 'rain': {
      const n = start(loopNoise(ctx));
      const f = filt('highpass', 1800);
      const g = ctx.createGain();
      g.gain.value = 0.22;
      n.connect(f).connect(g).connect(out);
      const n2 = start(loopNoise(ctx, true));
      const g2 = ctx.createGain();
      g2.gain.value = 0.25;
      n2.connect(filt('lowpass', 400)).connect(g2).connect(out);
      break;
    }
    case 'drone': {
      for (const [fq, det] of [[55, 0], [55.4, 0], [82.5, 0]] as const) {
        const o = start(ctx.createOscillator());
        o.type = 'sawtooth';
        o.frequency.value = fq + det;
        const f = filt('lowpass', 220);
        mod(0.05 + Math.random() * 0.05, 90, f.frequency);
        const g = ctx.createGain();
        g.gain.value = 0.06;
        o.connect(f).connect(g).connect(out);
      }
      every(9000, 8000, () => blip(880 + Math.random() * 600, 3, 0.012, 'sine', 600));
      break;
    }
    case 'night': {
      const n = start(loopNoise(ctx));
      const g = ctx.createGain();
      g.gain.value = 0.06;
      n.connect(filt('lowpass', 600)).connect(g).connect(out);
      every(180, 300, () => {
        for (let i = 0; i < 3; i++) setTimeout(() => blip(4200 + Math.random() * 300, 0.03, 0.02, 'sine'), i * 45);
      });
      break;
    }
    case 'city': {
      const n = start(loopNoise(ctx, true));
      const g = ctx.createGain();
      g.gain.value = 0.35;
      n.connect(filt('lowpass', 280)).connect(g).connect(out);
      every(7000, 9000, () => blip(330 + Math.random() * 120, 0.6, 0.02, 'square', 300));
      break;
    }
    case 'sea': {
      const n = start(loopNoise(ctx));
      const f = filt('lowpass', 700);
      const g = ctx.createGain();
      g.gain.value = 0.2;
      mod(0.12, 0.18, g.gain);
      mod(0.12, 300, f.frequency);
      n.connect(f).connect(g).connect(out);
      break;
    }
    case 'fire': {
      const n = start(loopNoise(ctx, true));
      const g = ctx.createGain();
      g.gain.value = 0.3;
      n.connect(filt('lowpass', 500)).connect(g).connect(out);
      every(90, 260, () => {
        const b = ctx.createBufferSource();
        b.buffer = noiseBuffer(ctx, 0.03);
        const bg = ctx.createGain();
        bg.gain.value = 0.05 + Math.random() * 0.12;
        b.connect(filt('highpass', 2000)).connect(bg).connect(out);
        b.start();
      });
      break;
    }
    case 'hum': {
      for (const fq of [60, 120, 180.5]) {
        const o = start(ctx.createOscillator());
        o.frequency.value = fq;
        const g = ctx.createGain();
        g.gain.value = fq === 60 ? 0.05 : 0.015;
        o.connect(g).connect(out);
      }
      const n = start(loopNoise(ctx));
      const g = ctx.createGain();
      g.gain.value = 0.03;
      n.connect(filt('bandpass', 1200, 3)).connect(g).connect(out);
      every(4000, 6000, () => blip(1500 + Math.random() * 800, 0.08, 0.02, 'square'));
      break;
    }
    case 'tension': {
      const o = start(ctx.createOscillator());
      o.frequency.value = 49;
      const g = ctx.createGain();
      g.gain.value = 0.0;
      mod(1.1, 0.12, g.gain);
      o.connect(g).connect(out);
      const o2 = start(ctx.createOscillator());
      o2.type = 'triangle';
      o2.frequency.value = 196;
      const g2 = ctx.createGain();
      g2.gain.value = 0.01;
      o2.connect(g2).connect(out);
      break;
    }
    case 'silence':
      break;
  }
  return () => {
    nodes.forEach((n) => {
      try {
        n.stop();
      } catch {
        /* already stopped */
      }
    });
    timers.forEach(clearTimeout);
  };
}

export function playBed(name: string | undefined): void {
  const bed = (BEDS as readonly string[]).includes(name ?? '') ? (name as Bed) : null;
  if (current?.name === bed) return;
  const a = audio();
  if (!a) return;
  if (!bedBus) {
    bedBus = a.ctx.createGain();
    bedBus.gain.value = vol().music;
    bedBus.connect(a.out);
  }
  const t = a.ctx.currentTime;
  if (current) {
    const old = current;
    old.out.gain.setTargetAtTime(0, t, 0.6);
    setTimeout(old.stop, 3000);
    current = null;
  }
  if (!bed || isMuted()) return;
  const out = a.ctx.createGain();
  out.gain.value = 0;
  out.gain.setTargetAtTime(1, t, 0.8);
  out.connect(bedBus);
  current = { name: bed, out, stop: build(bed, a.ctx, out) };
}

export function stopBed(): void {
  playBed(undefined);
}

// ---------------------------------------------------------------- one-shot SFX
function shot(build: (ctx: AudioContext, out: AudioNode) => void): void {
  if (isMuted()) return;
  const a = audio();
  if (!a) return;
  const g = a.ctx.createGain();
  g.gain.value = vol().sfx;
  g.connect(a.out);
  build(a.ctx, g);
}

const env = (ctx: AudioContext, out: AudioNode, peak: number, dur: number, at = 0) => {
  const g = ctx.createGain();
  const t = ctx.currentTime + at;
  g.gain.setValueAtTime(0.0001, t);
  g.gain.exponentialRampToValueAtTime(peak, t + 0.008);
  g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
  g.connect(out);
  return g;
};
const burst = (ctx: AudioContext, out: AudioNode, dur: number, type: BiquadFilterType, freq: number, peak: number, at = 0) => {
  const s = ctx.createBufferSource();
  s.buffer = noiseBuffer(ctx, dur + 0.05, type === 'lowpass');
  const f = ctx.createBiquadFilter();
  f.type = type;
  f.frequency.value = freq;
  s.connect(f).connect(env(ctx, out, peak, dur, at));
  s.start(ctx.currentTime + at);
};
const osc = (ctx: AudioContext, out: AudioNode, type: OscillatorType, f0: number, f1: number, dur: number, peak: number, at = 0) => {
  const o = ctx.createOscillator();
  o.type = type;
  const t = ctx.currentTime + at;
  o.frequency.setValueAtTime(f0, t);
  o.frequency.exponentialRampToValueAtTime(f1, t + dur);
  o.connect(env(ctx, out, peak, dur, at));
  o.start(t);
  o.stop(t + dur + 0.05);
};

export const SFX: Record<string, () => void> = {
  knock: () => shot((c, o) => [0, 0.22, 0.44].forEach((t) => (burst(c, o, 0.08, 'lowpass', 300, 0.9, t), osc(c, o, 'sine', 120, 60, 0.1, 0.5, t)))),
  door: () => shot((c, o) => (osc(c, o, 'sawtooth', 180, 120, 0.9, 0.05), burst(c, o, 0.25, 'lowpass', 200, 0.8, 0.85))),
  creak: () => shot((c, o) => osc(c, o, 'sawtooth', 320, 180, 1.2, 0.04)),
  thunder: () => shot((c, o) => (burst(c, o, 2.5, 'lowpass', 120, 1.2), burst(c, o, 0.3, 'lowpass', 600, 0.6))),
  gunshot: () => shot((c, o) => (burst(c, o, 0.4, 'lowpass', 1200, 1.3), burst(c, o, 1.2, 'lowpass', 180, 0.5, 0.05))),
  footsteps: () => shot((c, o) => [0, 0.45, 0.9, 1.35].forEach((t) => burst(c, o, 0.07, 'lowpass', 400, 0.6, t))),
  splash: () => shot((c, o) => burst(c, o, 0.8, 'bandpass', 900, 0.7)),
  static: () => shot((c, o) => burst(c, o, 1.2, 'highpass', 2500, 0.25)),
  beep: () => shot((c, o) => [0, 0.25].forEach((t) => osc(c, o, 'square', 1200, 1200, 0.12, 0.08, t))),
  alarm: () => shot((c, o) => [0, 0.5, 1].forEach((t) => osc(c, o, 'sawtooth', 600, 900, 0.45, 0.06, t))),
  heartbeat: () => shot((c, o) => [0, 0.18, 0.9, 1.08].forEach((t) => osc(c, o, 'sine', 70, 40, 0.15, 0.8, t))),
  glass: () => shot((c, o) => (burst(c, o, 0.5, 'highpass', 4000, 0.4), [0, 0.05, 0.12].forEach((t) => osc(c, o, 'sine', 3200 + t * 4000, 2800, 0.3, 0.05, t)))),
  chime: () => shot((c, o) => [0, 0.12, 0.24].forEach((t, i) => osc(c, o, 'triangle', [880, 1108, 1320][i], [880, 1108, 1320][i], 1.2, 0.08, t))),
  howl: () => shot((c, o) => osc(c, o, 'sine', 400, 700, 2.2, 0.06)),
  engine: () => shot((c, o) => osc(c, o, 'sawtooth', 50, 90, 2.5, 0.08)),
  whisper: () => shot((c, o) => burst(c, o, 1.6, 'bandpass', 2400, 0.12)),
  click: () => shot((c, o) => burst(c, o, 0.03, 'highpass', 3000, 0.4)),
  stinger: () => shot((c, o) => [0, 0.02].forEach((t) => osc(c, o, 'sawtooth', 110 + t * 1000, 55, 1.5, 0.08, t))),
};

export function playSfx(name: string | undefined): void {
  if (name && SFX[name]) SFX[name]();
}

export const uiSound = {
  hover: () => shot((c, o) => osc(c, o, 'sine', 1400, 1500, 0.04, 0.015)),
  choose: () => shot((c, o) => (osc(c, o, 'triangle', 520, 780, 0.12, 0.06), burst(c, o, 0.2, 'bandpass', 1500, 0.06))),
  page: () => shot((c, o) => burst(c, o, 0.35, 'bandpass', 2200, 0.08)),
  ending: () => shot((c, o) => [0, 0.3, 0.6].forEach((t, i) => osc(c, o, 'triangle', [392, 494, 587][i], [392, 494, 587][i], 2.2, 0.05, t))),
};
