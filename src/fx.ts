// Weather/atmosphere particles on one canvas. Moods: rain, storm, snow, embers, dust, ash.
import { prefersReducedMotion } from './kit/kit';

type Kind = 'rain' | 'snow' | 'embers' | 'dust' | 'ash';
interface P { x: number; y: number; vx: number; vy: number; life: number; size: number; a: number }

const MOOD_FX: Record<string, Kind[]> = {
  rain: ['rain'], storm: ['rain'], snow: ['snow'], cold: ['snow'], embers: ['embers'], fire: ['embers'],
  dust: ['dust'], calm: ['dust'], eerie: ['dust'], ash: ['ash'], danger: ['ash'], dark: ['dust'],
};

export class Particles {
  private ctx: CanvasRenderingContext2D;
  private parts: P[] = [];
  private kinds: Kind[] = [];
  private raf = 0;
  private w = 0;
  private h = 0;
  private flash = 0;
  private storm = false;
  private nextBolt = 0;
  onLightning: (() => void) | null = null;

  constructor(private canvas: HTMLCanvasElement) {
    this.ctx = canvas.getContext('2d')!;
    const ro = new ResizeObserver(() => this.resize());
    ro.observe(canvas);
    this.resize();
  }

  private resize(): void {
    const dpr = Math.min(1.5, devicePixelRatio || 1);
    this.w = this.canvas.clientWidth;
    this.h = this.canvas.clientHeight;
    this.canvas.width = this.w * dpr;
    this.canvas.height = this.h * dpr;
    this.ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
  }

  setMood(mood: string | undefined): void {
    const kinds = MOOD_FX[mood ?? ''] ?? [];
    this.storm = mood === 'storm';
    if (kinds.join() === this.kinds.join()) return;
    this.kinds = kinds;
    this.parts = [];
    cancelAnimationFrame(this.raf);
    if (!kinds.length || prefersReducedMotion() || document.documentElement.dataset.motion === 'off') {
      this.ctx.clearRect(0, 0, this.w, this.h);
      return;
    }
    let last = performance.now();
    const loop = (now: number) => {
      const dt = Math.min(0.05, (now - last) / 1000);
      last = now;
      this.step(dt, now);
      this.raf = requestAnimationFrame(loop);
    };
    this.raf = requestAnimationFrame(loop);
  }

  private spawn(kind: Kind): P {
    const { w, h } = this;
    switch (kind) {
      case 'rain':
        return { x: Math.random() * (w + 200) - 100, y: -20, vx: -120, vy: 900 + Math.random() * 500, life: 2, size: 10 + Math.random() * 14, a: 0.25 + Math.random() * 0.3 };
      case 'snow':
        return { x: Math.random() * w, y: -10, vx: (Math.random() - 0.5) * 30, vy: 30 + Math.random() * 50, life: 20, size: 1 + Math.random() * 2.5, a: 0.5 + Math.random() * 0.5 };
      case 'embers':
        return { x: Math.random() * w, y: h + 10, vx: (Math.random() - 0.5) * 40, vy: -(40 + Math.random() * 90), life: 4 + Math.random() * 4, size: 1 + Math.random() * 2.2, a: 1 };
      case 'ash':
        return { x: Math.random() * w, y: -10, vx: 20 + Math.random() * 30, vy: 20 + Math.random() * 30, life: 20, size: 1 + Math.random() * 2, a: 0.4 };
      default:
        return { x: Math.random() * w, y: Math.random() * h, vx: (Math.random() - 0.5) * 8, vy: (Math.random() - 0.5) * 8, life: 6 + Math.random() * 6, size: 0.8 + Math.random() * 1.6, a: 0 };
    }
  }

  private step(dt: number, now: number): void {
    const { ctx, w, h } = this;
    const target = this.kinds.includes('rain') ? 260 : this.kinds.includes('dust') ? 60 : 140;
    for (const k of this.kinds) for (let i = 0; i < 6 && this.parts.length < target; i++) this.parts.push(Object.assign(this.spawn(k), { k }));
    ctx.clearRect(0, 0, w, h);
    if (this.storm && now > this.nextBolt) {
      this.nextBolt = now + 5000 + Math.random() * 9000;
      this.flash = 1;
      this.onLightning?.();
    }
    if (this.flash > 0) {
      ctx.fillStyle = `rgba(220,230,255,${this.flash * 0.35})`;
      ctx.fillRect(0, 0, w, h);
      this.flash -= dt * 3;
    }
    this.parts = this.parts.filter((p) => {
      const k = (p as P & { k: Kind }).k;
      p.x += p.vx * dt;
      p.y += p.vy * dt;
      p.life -= dt;
      if (k === 'snow' || k === 'ash') p.vx += Math.sin(p.y / 40) * 4 * dt;
      if (k === 'embers') p.vx += (Math.random() - 0.5) * 60 * dt;
      if (k === 'dust') p.a = Math.min(0.5, p.a + dt * 0.2) * Math.min(1, p.life);
      if (k === 'rain') {
        ctx.strokeStyle = `rgba(200,215,235,${p.a})`;
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.moveTo(p.x, p.y);
        ctx.lineTo(p.x + p.vx * 0.012, p.y - p.size);
        ctx.stroke();
      } else {
        const c = k === 'embers' ? `rgba(255,${120 + Math.floor(Math.random() * 80)},40,${Math.min(1, p.life / 2)})` : k === 'ash' ? `rgba(160,150,150,${p.a})` : `rgba(255,255,255,${p.a})`;
        ctx.fillStyle = c;
        ctx.beginPath();
        ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
        ctx.fill();
      }
      return p.life > 0 && p.y < h + 40 && p.y > -60 && p.x > -120 && p.x < w + 120;
    });
  }
}
