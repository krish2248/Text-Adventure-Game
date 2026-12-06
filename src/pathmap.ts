// Path map: the story's knot graph laid out in layers (breadth-first from the start),
// the player's route highlighted, unvisited branches greyed. Exportable as a PNG.
import type { StoryMeta } from './engine';
import { progress } from './progress';
import { toast } from './kit/kit';

export function layout(graph: Record<string, string[]>, start: string): { pos: Map<string, { x: number; y: number }>; cols: number; rows: number } {
  const depth = new Map<string, number>([[start, 0]]);
  const q = [start];
  while (q.length) {
    const k = q.shift()!;
    for (const t of graph[k] ?? []) if (!depth.has(t)) depth.set(t, depth.get(k)! + 1), q.push(t);
  }
  let maxD = Math.max(0, ...depth.values());
  for (const k of Object.keys(graph)) if (!depth.has(k)) depth.set(k, ++maxD);
  const byCol = new Map<number, string[]>();
  for (const [k, d] of depth) byCol.set(d, [...(byCol.get(d) ?? []), k]);
  const pos = new Map<string, { x: number; y: number }>();
  let rows = 0;
  for (const [d, ks] of byCol) {
    rows = Math.max(rows, ks.length);
    ks.forEach((k, i) => pos.set(k, { x: d, y: i - (ks.length - 1) / 2 }));
  }
  return { pos, cols: byCol.size, rows };
}

export function showPathMap(meta: StoryMeta, route: string[], heading: string): void {
  const keys = Object.keys(meta.graph);
  if (!keys.length) return toast('No map for this story');
  const start = route[0] && meta.graph[route[0]] ? route[0] : keys[0];
  const { pos, cols, rows } = layout(meta.graph, start);
  const everVisited = new Set(Object.values(progress(meta.id).routes).flat());
  const visited = new Set(route);
  const routeEdges = new Set(route.slice(1).map((k, i) => `${route[i]}>${k}`));
  const CW = 120;
  const RH = 34;
  const W = Math.max(600, cols * CW + 80);
  const H = Math.max(300, rows * RH + 80);
  const P = (k: string) => {
    const p = pos.get(k)!;
    return { x: 40 + p.x * CW, y: H / 2 + p.y * RH };
  };
  let edges = '';
  for (const [a, ts] of Object.entries(meta.graph))
    for (const b of ts) {
      if (!pos.has(a) || !pos.has(b)) continue;
      const pa = P(a);
      const pb = P(b);
      const on = routeEdges.has(`${a}>${b}`);
      const mx = (pa.x + pb.x) / 2;
      edges += `<path d="M${pa.x} ${pa.y} C${mx} ${pa.y} ${mx} ${pb.y} ${pb.x} ${pb.y}" class="${on ? 'e-on' : 'e'}"/>`;
    }
  const endingKnots = new Set(Object.keys(meta.graph).filter((k) => meta.graph[k].length === 0));
  let nodes = '';
  for (const k of keys) {
    if (!pos.has(k)) continue;
    const { x, y } = P(k);
    const cls = visited.has(k) ? 'n-on' : everVisited.has(k) ? 'n-seen' : 'n';
    nodes += `<g class="${cls}${endingKnots.has(k) ? ' n-end' : ''}"><circle cx="${x}" cy="${y}" r="${visited.has(k) ? 7 : 5}"/><title>${k.replace(/_/g, ' ')}</title></g>`;
  }
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${W}" height="${H}" class="pathmap-svg"><style>.e{fill:none;stroke:#5a5f73;stroke-opacity:.35;stroke-width:1.2}.e-on{fill:none;stroke:#ffcf6b;stroke-width:3}.n circle{fill:#3a3f52}.n-seen circle{fill:#7d86a8}.n-on circle{fill:#ffcf6b;stroke:#fff;stroke-width:1.5}.n-end circle{stroke:#ff6b6b;stroke-width:2}</style><rect width="100%" height="100%" fill="#0d0f17"/><text x="20" y="28" fill="#e9ecf5" font-family="Georgia,serif" font-size="18">${meta.title} — ${heading.replace(/[<&]/g, '')}</text>${edges}${nodes}</svg>`;
  const back = document.createElement('div');
  back.className = 'modal-backdrop';
  back.innerHTML = `<div class="modal card pathmap" role="dialog" aria-modal="true" aria-label="Path map">
    <h2>${heading.replace(/[<&]/g, '')}</h2>
    <p class="muted">Your route is gold. Grey dots are places you haven't been — ${keys.length - everVisited.size} of ${keys.length} still unexplored. Red rings are endings.</p>
    <div class="pathmap-scroll">${svg}</div>
    <div class="row"><button class="btn btn-primary" data-dl>Save as image</button><button class="btn" data-close>Close</button></div></div>`;
  back.addEventListener('click', async (e) => {
    const t = e.target as HTMLElement;
    if (t === back || t.closest('[data-close]')) back.remove();
    if (t.closest('[data-dl]')) {
      const img = new Image();
      img.src = 'data:image/svg+xml;charset=utf-8,' + encodeURIComponent(svg);
      await img.decode();
      const c = document.createElement('canvas');
      c.width = W * 2;
      c.height = H * 2;
      const g = c.getContext('2d')!;
      g.scale(2, 2);
      g.drawImage(img, 0, 0);
      c.toBlob(async (blob) => {
        if (!blob) return;
        const file = new File([blob], `${meta.id}-path.png`, { type: 'image/png' });
        if (navigator.canShare?.({ files: [file] })) await navigator.share({ files: [file], title: meta.title }).catch(() => {});
        else {
          const a = document.createElement('a');
          a.href = URL.createObjectURL(blob);
          a.download = file.name;
          a.click();
          setTimeout(() => URL.revokeObjectURL(a.href), 1000);
        }
      });
    }
  });
  back.addEventListener('keydown', (e) => e.key === 'Escape' && back.remove());
  document.body.append(back);
  back.querySelector<HTMLElement>('[data-close]')?.focus();
  const scroller = back.querySelector<HTMLElement>('.pathmap-scroll')!;
  const last = route[route.length - 1];
  if (last && pos.has(last)) scroller.scrollLeft = P(last).x - scroller.clientWidth / 2;
}
