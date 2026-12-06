// Procedural "matte paintings": every location id renders a layered SVG scene, seeded by its
// name so the same place always looks the same. Used until real images are dropped into
// assets/raw/ (see tools/images.mjs) — the game should look intentional either way.
import { hashString, seeded } from './kit/kit';

export type Archetype = 'forest' | 'cave' | 'interior' | 'corridor' | 'city' | 'water' | 'landscape' | 'space' | 'castle' | 'house' | 'desert' | 'snow';

const KEYWORDS: [Archetype, RegExp][] = [
  ['space', /space|orbit|planet|stars|void|cosmos|nebula|hull_ext|eva/],
  ['corridor', /corridor|hallway|passage|deck|airlock|bay|lab|reactor|medbay|module|hangar|vent|shaft|bunker|server|tunnel_lit|ward|subway|metro/],
  ['cave', /cave|tunnel|mine|crypt|catacomb|dungeon|cellar|sewer|grotto|tomb|well|pit|vault|lair|basement/],
  ['interior', /hall|room|library|study|bedroom|kitchen|attic|office|cell|chapel|nursery|parlor|parlour|foyer|ballroom|gallery|interior|apartment|bar|cabin|inn|tavern|church|throne|cockpit|car_in|train|safehouse|hotel|motel|bathroom|stair|landing|dining|conservatory|greenhouse|lodge|hut|tent|shop|morgue|archive|interrogation|bunk/],
  ['city', /street|city|alley|rooftop|dock|embassy|station|market|plaza|square|bridge|highway|road|parking|harbour_town|downtown|cafe|metro_ext|border|checkpoint/],
  ['water', /sea|lake|river|shore|beach|coast|ferry|boat|harbou?r|ocean|rapids|waterfall|bay_ext|pier|island|swamp|marsh|creek|stream/],
  ['snow', /snow|tundra|glacier|ice|frozen|blizzard|arctic/],
  ['desert', /desert|dune|canyon|mesa|badlands|wasteland|sand/],
  ['castle', /castle|keep|tower|gate|village|temple|ruin|fort|citadel|monastery|shrine|walls|battlement|courtyard|abbey|town/],
  ['house', /house|mansion|manor|exterior|porch|garden|cottage|farm|yard|driveway|grounds/],
  ['forest', /forest|wood|tree|grove|clearing|glade|jungle|thicket|trail|camp|undergrowth|pines|orchard/],
  ['landscape', /mountain|ridge|peak|pass|cliff|valley|plain|field|meadow|hill|moor|heath|crash|wreck|sky|summit|outlook/],
];

export function archetypeOf(location: string, hint?: Archetype): Archetype {
  if (hint) return hint;
  const id = location.toLowerCase();
  for (const [a, re] of KEYWORDS) if (re.test(id)) return a;
  return 'landscape';
}

export interface Palette {
  sky: [string, string];
  far: string;
  mid: string;
  near: string;
  light: string;
  accent: string;
}

const BASE: Record<string, Palette> = {
  night: { sky: ['#0b1026', '#2a2f55'], far: '#1c2142', mid: '#11152c', near: '#06070f', light: '#cfd8ff', accent: '#8aa2ff' },
  dusk: { sky: ['#1d1238', '#c4603f'], far: '#3a2445', mid: '#22162d', near: '#0b0710', light: '#ffd29a', accent: '#ff8a4a' },
  day: { sky: ['#5d8fc4', '#d9e8f2'], far: '#7d97a8', mid: '#3f5b54', near: '#1b2a22', light: '#fff5d6', accent: '#ffd27a' },
  fog: { sky: ['#5a6268', '#a8afb0'], far: '#7b8387', mid: '#4b5357', near: '#1f2326', light: '#eef2f2', accent: '#c9d3d6' },
  blood: { sky: ['#1a0507', '#5c1010'], far: '#3a0b0e', mid: '#220608', near: '#0a0203', light: '#ffb0a0', accent: '#ff3b2f' },
  green: { sky: ['#03140a', '#0c3a1e'], far: '#0c2a17', mid: '#06180c', near: '#020a05', light: '#a8ffc0', accent: '#39ff88' },
  sepia: { sky: ['#2b1d10', '#a67b46'], far: '#5a3e22', mid: '#3a2814', near: '#170f07', light: '#ffe3b0', accent: '#e0a050' },
  ice: { sky: ['#0c1a2b', '#7fa6c6'], far: '#9ab7cf', mid: '#5c7a92', near: '#1b2836', light: '#f2fbff', accent: '#bfe6ff' },
  ember: { sky: ['#140606', '#7a2a0c'], far: '#3c1a10', mid: '#1f0d08', near: '#090403', light: '#ffcf80', accent: '#ff7a1a' },
  mono: { sky: ['#0d0d0d', '#4a4a4a'], far: '#3a3a3a', mid: '#222', near: '#090909', light: '#f0f0f0', accent: '#bdbdbd' },
};

const MOOD_TO_BASE: Record<string, string> = {
  danger: 'blood', blood: 'blood', calm: 'day', day: 'day', dawn: 'dusk', dusk: 'dusk', fog: 'fog', rain: 'fog', storm: 'fog',
  dark: 'night', night: 'night', embers: 'ember', fire: 'ember', snow: 'ice', cold: 'ice', noir: 'mono', eerie: 'green', tech: 'green',
};

export function paletteFor(mood: string | undefined, storyPalette: string[] | undefined, skin: string): Palette {
  let base = BASE[MOOD_TO_BASE[mood ?? ''] ?? ''] ?? (skin === 'crt' ? BASE.green : skin === 'noir' ? BASE.mono : skin === 'parchment' ? BASE.sepia : skin === 'survival' ? BASE.dusk : BASE.night);
  if (storyPalette?.length === 3 && !mood) {
    const [a, b, c] = storyPalette;
    base = { ...base, sky: [a, b], accent: c, light: base.light };
  }
  return base;
}

const f = (n: number) => n.toFixed(1);

function ridge(rnd: () => number, y: number, amp: number, step: number, w = 1920, h = 1080, sharp = false): string {
  let d = `M0 ${h} L0 ${f(y)}`;
  let cy = y;
  for (let x = 0; x <= w + step; x += step) {
    cy = Math.max(y - amp, Math.min(y + amp, cy + (rnd() - 0.5) * amp * (sharp ? 1.6 : 0.9)));
    d += sharp ? ` L${f(x)} ${f(cy)}` : ` Q${f(x - step / 2)} ${f(cy + (rnd() - 0.5) * amp * 0.5)} ${f(x)} ${f(cy)}`;
  }
  return d + ` L${w} ${h} Z`;
}

function trees(rnd: () => number, baseY: number, count: number, minH: number, maxH: number, color: string, w = 1920): string {
  let s = '';
  for (let i = 0; i < count; i++) {
    const x = rnd() * w;
    const h = minH + rnd() * (maxH - minH);
    const tw = h * (0.22 + rnd() * 0.12);
    const y = baseY + rnd() * 40;
    // layered conifer
    s += `<path fill="${color}" d="M${f(x)} ${f(y - h)} L${f(x - tw)} ${f(y)} L${f(x + tw)} ${f(y)} Z M${f(x)} ${f(y - h * 0.75)} L${f(x - tw * 1.25)} ${f(y - h * 0.15)} L${f(x + tw * 1.25)} ${f(y - h * 0.15)} Z"/>`;
    s += `<rect fill="${color}" x="${f(x - tw * 0.1)}" y="${f(y - 4)}" width="${f(tw * 0.2)}" height="${f(60)}"/>`;
  }
  return s;
}

function skyline(rnd: () => number, baseY: number, color: string, windowColor: string, density: number, w = 1920): string {
  let s = '';
  let x = -20;
  while (x < w) {
    const bw = 60 + rnd() * 140;
    const bh = 120 + rnd() * 420;
    s += `<rect fill="${color}" x="${f(x)}" y="${f(baseY - bh)}" width="${f(bw)}" height="${f(bh + 400)}"/>`;
    if (rnd() < 0.3) s += `<rect fill="${color}" x="${f(x + bw * 0.4)}" y="${f(baseY - bh - 40)}" width="4" height="40"/>`;
    for (let wy = baseY - bh + 18; wy < baseY - 10; wy += 22)
      for (let wx = x + 10; wx < x + bw - 12; wx += 18) if (rnd() < density) s += `<rect fill="${windowColor}" opacity="${f(0.35 + rnd() * 0.6)}" x="${f(wx)}" y="${f(wy)}" width="7" height="10"/>`;
    x += bw + rnd() * 12;
  }
  return s;
}

function stars(rnd: () => number, n: number, maxY: number, color: string, w = 1920): string {
  let s = '';
  for (let i = 0; i < n; i++) s += `<circle cx="${f(rnd() * w)}" cy="${f(rnd() * maxY)}" r="${f(rnd() * 1.6 + 0.3)}" fill="${color}" opacity="${f(0.3 + rnd() * 0.7)}"/>`;
  return s;
}

export function paint(location: string, opts: { mood?: string; palette?: string[]; skin: string; hint?: Archetype }): string {
  const rnd = seeded(hashString(location));
  const P = paletteFor(opts.mood, opts.palette, opts.skin);
  const A = archetypeOf(location, opts.hint);
  const W = 1920;
  const H = 1080;
  const id = `g${hashString(location + (opts.mood ?? '')).toString(36)}`;
  let defs = `<linearGradient id="${id}s" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${P.sky[0]}"/><stop offset="1" stop-color="${P.sky[1]}"/></linearGradient>
    <radialGradient id="${id}g" cx="0.5" cy="0.5" r="0.5"><stop offset="0" stop-color="${P.light}" stop-opacity="0.85"/><stop offset="0.25" stop-color="${P.light}" stop-opacity="0.25"/><stop offset="1" stop-color="${P.light}" stop-opacity="0"/></radialGradient>
    <linearGradient id="${id}f" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${P.sky[1]}" stop-opacity="0"/><stop offset="1" stop-color="${P.sky[1]}" stop-opacity="0.55"/></linearGradient>
    <radialGradient id="${id}v" cx="0.5" cy="0.45" r="0.75"><stop offset="0.55" stop-color="#000" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity="0.75"/></radialGradient>
    <linearGradient id="${id}r" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${P.light}" stop-opacity="0.22"/><stop offset="1" stop-color="${P.light}" stop-opacity="0"/></linearGradient>`;
  let body = `<rect width="${W}" height="${H}" fill="url(#${id}s)"/>`;
  const glowX = 300 + rnd() * 1320;
  const glowY = 160 + rnd() * 260;
  const sky = (n = 160) => stars(rnd, n, 600, P.light) + `<circle cx="${f(glowX)}" cy="${f(glowY)}" r="${f(260 + rnd() * 120)}" fill="url(#${id}g)"/><circle cx="${f(glowX)}" cy="${f(glowY)}" r="${f(34 + rnd() * 26)}" fill="${P.light}" opacity="0.9"/>`;

  switch (A) {
    case 'forest':
      body += sky(80);
      body += `<path fill="${P.far}" d="${ridge(rnd, 640, 60, 120)}"/>`;
      body += trees(rnd, 700, 45, 160, 300, P.far);
      body += `<rect y="640" width="${W}" height="440" fill="url(#${id}f)"/>`;
      body += trees(rnd, 820, 26, 300, 520, P.mid);
      body += trees(rnd, 1000, 10, 600, 900, P.near);
      body += `<path fill="${P.near}" d="${ridge(rnd, 960, 30, 160)}"/>`;
      break;
    case 'cave': {
      body = `<rect width="${W}" height="${H}" fill="${P.near}"/>`;
      body += `<ellipse cx="${f(W / 2 + (rnd() - 0.5) * 400)}" cy="560" rx="${f(520 + rnd() * 200)}" ry="${f(360 + rnd() * 120)}" fill="${P.mid}"/>`;
      body += `<ellipse cx="${f(W / 2 + (rnd() - 0.5) * 300)}" cy="600" rx="${f(300 + rnd() * 120)}" ry="${f(220 + rnd() * 60)}" fill="${P.far}"/>`;
      body += `<circle cx="${f(W / 2)}" cy="620" r="420" fill="url(#${id}g)" opacity="0.35"/>`;
      for (let i = 0; i < 26; i++) {
        const x = rnd() * W;
        const len = 80 + rnd() * 260;
        const w = 20 + rnd() * 60;
        body += `<path fill="${P.near}" d="M${f(x - w)} 0 L${f(x + w)} 0 L${f(x + rnd() * 10)} ${f(len)} Z"/>`;
        if (rnd() < 0.5) body += `<path fill="${P.near}" d="M${f(x - w)} ${H} L${f(x + w)} ${H} L${f(x)} ${f(H - len * 0.7)} Z"/>`;
      }
      body += `<path fill="${P.near}" d="${ridge(rnd, 940, 40, 90, W, H, true)}"/>`;
      break;
    }
    case 'interior': {
      const vx = W / 2 + (rnd() - 0.5) * 300;
      const back = { x: vx - 420, y: 240, w: 840, h: 520 };
      body = `<rect width="${W}" height="${H}" fill="${P.mid}"/>`;
      body += `<path fill="${P.far}" d="M0 0 L${W} 0 L${f(back.x + back.w)} ${back.y} L${f(back.x)} ${back.y} Z"/>`;
      body += `<path fill="${P.near}" d="M0 ${H} L${W} ${H} L${f(back.x + back.w)} ${back.y + back.h} L${f(back.x)} ${back.y + back.h} Z"/>`;
      body += `<rect x="${f(back.x)}" y="${back.y}" width="${back.w}" height="${back.h}" fill="${P.far}"/>`;
      // window or doorway with light
      const isWindow = rnd() < 0.55;
      const ww = isWindow ? 220 : 170;
      const wh = isWindow ? 260 : 380;
      const wx = back.x + 80 + rnd() * (back.w - ww - 160);
      const wy = isWindow ? back.y + 70 : back.y + back.h - wh;
      body += `<rect x="${f(wx)}" y="${f(wy)}" width="${ww}" height="${wh}" fill="${P.sky[1]}"/>`;
      if (isWindow) body += `<path d="M${f(wx + ww / 2)} ${f(wy)} v${wh} M${f(wx)} ${f(wy + wh / 2)} h${ww}" stroke="${P.far}" stroke-width="10"/>`;
      body += `<path d="M${f(wx)} ${f(wy)} L${f(wx + ww)} ${f(wy)} L${f(wx + ww * 2.6)} ${H} L${f(wx - ww * 1.4)} ${H} Z" fill="url(#${id}r)"/>`;
      // side furniture silhouettes
      for (let i = 0; i < 3; i++) {
        const fx = rnd() < 0.5 ? rnd() * 360 : W - 360 + rnd() * 300;
        const fh = 180 + rnd() * 320;
        body += `<rect x="${f(fx)}" y="${f(H - fh - 60)}" width="${f(90 + rnd() * 160)}" height="${f(fh + 60)}" fill="${P.near}" rx="6"/>`;
      }
      body += `<circle cx="${f(wx + ww / 2)}" cy="${f(wy + wh / 2)}" r="380" fill="url(#${id}g)" opacity="0.4"/>`;
      break;
    }
    case 'corridor': {
      const cx = W / 2 + (rnd() - 0.5) * 200;
      const cy = 520;
      body = `<rect width="${W}" height="${H}" fill="${P.near}"/>`;
      for (let i = 9; i >= 0; i--) {
        const k = i / 9;
        const w = 140 + k * 1700;
        const h = 90 + k * 1000;
        body += `<rect x="${f(cx - w / 2)}" y="${f(cy - h / 2)}" width="${f(w)}" height="${f(h)}" fill="none" stroke="${i % 2 ? P.mid : P.far}" stroke-width="${f(4 + k * 26)}"/>`;
        if (i % 3 === 0) body += `<rect x="${f(cx - w * 0.18)}" y="${f(cy - h / 2 + 4)}" width="${f(w * 0.36)}" height="${f(3 + k * 10)}" fill="${P.accent}" opacity="0.85"/>`;
      }
      body += `<rect x="${f(cx - 70)}" y="${f(cy - 45)}" width="140" height="90" fill="${P.light}" opacity="0.6"/>`;
      body += `<circle cx="${f(cx)}" cy="${f(cy)}" r="300" fill="url(#${id}g)" opacity="0.5"/>`;
      break;
    }
    case 'city':
      body += sky(60);
      body += skyline(rnd, 760, P.far, P.accent, 0.18);
      body += `<rect y="600" width="${W}" height="480" fill="url(#${id}f)"/>`;
      body += skyline(rnd, 900, P.mid, P.light, 0.25);
      body += `<rect y="900" width="${W}" height="180" fill="${P.near}"/>`;
      for (let i = 0; i < 6; i++) {
        const x = 120 + i * 340 + rnd() * 60;
        body += `<rect x="${f(x)}" y="640" width="8" height="300" fill="${P.near}"/><circle cx="${f(x + 4)}" cy="640" r="70" fill="url(#${id}g)" opacity="0.5"/>`;
      }
      body += `<path d="M0 990 H${W}" stroke="${P.light}" stroke-opacity="0.15" stroke-width="3" stroke-dasharray="60 50"/>`;
      break;
    case 'water': {
      body += sky(120);
      body += `<path fill="${P.far}" d="${ridge(rnd, 600, 40, 140)}"/>`;
      body += `<rect y="640" width="${W}" height="440" fill="${P.mid}"/>`;
      body += `<rect x="${f(glowX - 40)}" y="640" width="80" height="440" fill="${P.light}" opacity="0.18"/>`;
      for (let y = 660; y < H; y += 14 + (y - 640) / 18) body += `<path d="M0 ${f(y)} ${Array.from({ length: 24 }, (_, i) => `Q${f(i * 80 + 40)} ${f(y - 4 - rnd() * 4)} ${f(i * 80 + 80)} ${f(y)}`).join(' ')}" fill="none" stroke="${P.light}" stroke-opacity="${f(0.05 + (y - 640) / 4000)}" stroke-width="2"/>`;
      if (rnd() < 0.5) body += `<path fill="${P.near}" d="M${f(W * 0.62)} 700 h260 l-40 40 h-190 z M${f(W * 0.62 + 110)} 700 v-120 l70 110 z"/>`;
      body += `<path fill="${P.near}" d="${ridge(rnd, 1010, 25, 200)}"/>`;
      break;
    }
    case 'snow':
    case 'desert':
    case 'landscape': {
      body += sky(A === 'desert' ? 40 : 140);
      body += `<path fill="${P.far}" d="${ridge(rnd, 560, 150, 110, W, H, A !== 'desert')}"/>`;
      if (A === 'snow') body += `<path fill="${P.light}" opacity="0.25" d="${ridge(rnd, 560, 150, 110, W, H, true)}"/>`;
      body += `<rect y="500" width="${W}" height="580" fill="url(#${id}f)"/>`;
      body += `<path fill="${P.mid}" d="${ridge(rnd, 760, 90, 160, W, H, A === 'snow')}"/>`;
      if (A !== 'desert' && rnd() < 0.6) body += trees(rnd, 900, 14, 90, 200, P.mid);
      body += `<path fill="${P.near}" d="${ridge(rnd, 930, 50, 200)}"/>`;
      if (/camp|fire/.test(location)) body += `<circle cx="${f(W * 0.5)}" cy="940" r="230" fill="url(#${id}g)" opacity="0.8"/><path fill="${P.accent}" d="M${f(W * 0.5 - 22)} 950 Q${f(W * 0.5)} 860 ${f(W * 0.5 + 22)} 950 Z"/>`;
      break;
    }
    case 'space': {
      body = `<rect width="${W}" height="${H}" fill="#020208"/>` + stars(rnd, 420, H, '#ffffff');
      const pr = 260 + rnd() * 340;
      const px = rnd() < 0.5 ? 380 : 1500;
      body += `<circle cx="${f(px)}" cy="${f(700 + rnd() * 200)}" r="${f(pr)}" fill="${P.far}"/><circle cx="${f(px - pr * 0.25)}" cy="${f(700 - pr * 0.2)}" r="${f(pr * 0.98)}" fill="${P.sky[1]}" opacity="0.18"/>`;
      body += `<circle cx="${f(px)}" cy="${f(800)}" r="${f(pr * 1.6)}" fill="url(#${id}g)" opacity="0.25"/>`;
      body += `<path fill="${P.mid}" d="M${f(W * 0.55)} 520 l300 -40 l80 20 l-80 22 l-300 30 z"/><rect x="${f(W * 0.55 + 60)}" y="455" width="40" height="110" fill="${P.mid}"/><rect x="${f(W * 0.55 + 280)}" y="476" width="6" height="6" fill="${P.accent}"/>`;
      break;
    }
    case 'castle':
    case 'house': {
      body += sky(130);
      body += `<path fill="${P.far}" d="${ridge(rnd, 700, 70, 150)}"/>`;
      const cx = W * (0.3 + rnd() * 0.4);
      const base = 820;
      if (A === 'castle') {
        const parts = 3 + Math.floor(rnd() * 3);
        for (let i = 0; i < parts; i++) {
          const tw = 80 + rnd() * 90;
          const th = 240 + rnd() * 300;
          const tx = cx - 400 + i * (800 / parts) + rnd() * 40;
          body += `<rect x="${f(tx)}" y="${f(base - th)}" width="${f(tw)}" height="${f(th)}" fill="${P.mid}"/>`;
          body += `<path fill="${P.mid}" d="M${f(tx - 12)} ${f(base - th)} L${f(tx + tw / 2)} ${f(base - th - 90 - rnd() * 60)} L${f(tx + tw + 12)} ${f(base - th)} Z"/>`;
          if (rnd() < 0.7) body += `<rect x="${f(tx + tw / 2 - 8)}" y="${f(base - th + 60)}" width="16" height="26" fill="${P.accent}" opacity="0.9"/>`;
        }
        body += `<rect x="${f(cx - 420)}" y="${f(base - 160)}" width="880" height="200" fill="${P.mid}"/>`;
        for (let x = cx - 420; x < cx + 460; x += 44) body += `<rect x="${f(x)}" y="${f(base - 186)}" width="26" height="28" fill="${P.mid}"/>`;
      } else {
        const hw = 620;
        body += `<rect x="${f(cx - hw / 2)}" y="${f(base - 300)}" width="${hw}" height="340" fill="${P.mid}"/>`;
        body += `<path fill="${P.mid}" d="M${f(cx - hw / 2 - 40)} ${f(base - 300)} L${f(cx - 80)} ${f(base - 520)} L${f(cx + 80)} ${f(base - 520)} L${f(cx + hw / 2 + 40)} ${f(base - 300)} Z"/>`;
        body += `<rect x="${f(cx + 120)}" y="${f(base - 600)}" width="60" height="140" fill="${P.mid}"/>`;
        const lit = Math.floor(rnd() * 6);
        for (let i = 0; i < 6; i++) body += `<rect x="${f(cx - hw / 2 + 50 + (i % 3) * 200)}" y="${f(base - 260 + Math.floor(i / 3) * 140)}" width="70" height="90" fill="${i === lit ? P.accent : P.near}" opacity="${i === lit ? 0.95 : 0.8}"/>`;
        body += `<rect x="${f(cx - 50)}" y="${f(base - 120)}" width="100" height="160" fill="${P.near}"/>`;
      }
      body += `<rect y="600" width="${W}" height="480" fill="url(#${id}f)" opacity="0.6"/>`;
      body += trees(rnd, 1000, 8, 380, 700, P.near);
      body += `<path fill="${P.near}" d="${ridge(rnd, 950, 40, 180)}"/>`;
      break;
    }
  }
  body += `<rect width="${W}" height="${H}" fill="url(#${id}v)"/>`;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" preserveAspectRatio="xMidYMid slice" aria-hidden="true"><defs>${defs}</defs>${body}</svg>`;
}

export const prettyLocation = (id: string): string =>
  id
    .replace(/_\d+$/, '')
    .split(/[_-]+/)
    .map((w) => w[0]?.toUpperCase() + w.slice(1))
    .join(' ');
