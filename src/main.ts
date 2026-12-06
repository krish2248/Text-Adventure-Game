import './kit/arcade.css';
import './styles/base.css';
import './styles/stage.css';
import './styles/skins.css';
import { initTheme, mountHubBar, toast } from './kit/kit';
import { paint } from './art';
import type { StoryMeta } from './engine';
import { playStory } from './stage';
import { progress, readSave } from './progress';
import { applySettings, openSettings } from './settings-ui';
import { showPathMap } from './pathmap';

const GAME = 'text-adventure';
initTheme(GAME, 'neon');
applySettings();
const BASE = import.meta.env.BASE_URL;
const app = document.getElementById('app')!;
const view = document.getElementById('view')!;
let library: StoryMeta[] = [];
let dispose: (() => void) | null = null;
const esc = (s: string) => s.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]!);

mountHubBar(app, { gameId: GAME, title: 'Choicebound', onSettings: () => openSettings() });

async function loadLibrary(): Promise<StoryMeta[]> {
  if (library.length) return library;
  const r = await fetch(`${BASE}stories/index.json`);
  library = await r.json();
  return library;
}

const coverScene = (m: StoryMeta) => m.scenes[0] ?? m.id;
const kindIcon: Record<string, string> = { good: '☀', bad: '☠', secret: '✦', neutral: '◆' };

function card(m: StoryMeta): string {
  const p = progress(m.id);
  const found = Object.keys(p.endings).length;
  const auto = readSave(m.id, 'auto');
  return `<article class="story-card" data-id="${m.id}" data-skin="${m.skin}">
    <button class="story-open" data-open="${m.id}">
      <div class="cover" data-cover="${m.id}"></div>
      <div class="story-info">
        <span class="genre">${esc(m.genre)}</span>
        <h3>${esc(m.title)}</h3>
        <p>${esc(m.blurb)}</p>
        <div class="meta tabular"><span>~${m.minutes} min per path</span><span>${m.endings.length} endings</span>${found ? `<span class="found">${found}/${m.endings.length} found</span>` : ''}</div>
      </div>
    </button>
    ${auto ? `<a class="btn btn-sm continue" href="#/play/${m.id}?continue=1">Continue · ${esc(auto.label)}</a>` : ''}
  </article>`;
}

// Covers are painted lazily (when near the viewport, in idle time) so the home page
// doesn't block the main thread generating 14 SVG scenes at once.
let coverObserver: IntersectionObserver | null = null;
function paintCoversLazily(): void {
  coverObserver?.disconnect();
  const idle = (fn: () => void) => ('requestIdleCallback' in window ? (window as Window & { requestIdleCallback: (f: () => void) => void }).requestIdleCallback(fn) : setTimeout(fn, 1));
  coverObserver = new IntersectionObserver(
    (entries) => {
      for (const e of entries) {
        if (!e.isIntersecting) continue;
        const el = e.target as HTMLElement;
        coverObserver!.unobserve(el);
        const m = library.find((x) => x.id === el.dataset.cover);
        if (m) idle(() => (el.innerHTML = paint(coverScene(m), { palette: m.palette, skin: m.skin })));
      }
    },
    { rootMargin: '200px' },
  );
  view.querySelectorAll<HTMLElement>('[data-cover]').forEach((el) => coverObserver!.observe(el));
}

async function home(): Promise<void> {
  const lib = await loadLibrary();
  const main = lib.filter((m) => !m.legacy);
  const legacy = lib.filter((m) => m.legacy);
  const featured = main[new Date().getDate() % Math.max(1, main.length)];
  const totalEndings = main.reduce((s, m) => s + m.endings.length, 0);
  const foundEndings = main.reduce((s, m) => s + Object.keys(progress(m.id).endings).length, 0);
  document.title = 'Choicebound — cinematic interactive stories';
  view.innerHTML = `
    <section class="hero" data-skin="${featured?.skin ?? 'cinema'}">
      <div class="hero-art kb-a" ${featured ? `data-cover="${featured.id}"` : ''}></div>
      <div class="hero-text">
        <p class="kicker">Choicebound · cinematic interactive stories</p>
        <h1>Every choice<br>leaves a mark.</h1>
        <p class="lede">${main.length} long-form ${main.length === 1 ? "story" : "stories"} where choices come back to haunt you — ${totalEndings} endings to find. No account, no ads in the middle of a scene, saves itself after every choice.</p>
        ${featured ? `<div class="row"><a class="btn btn-primary" href="#/play/${featured.id}">Start “${esc(featured.title)}”</a><button class="btn" data-open="${featured.id}">About this story</button></div>` : ''}
        ${foundEndings ? `<p class="muted tabular">You've found ${foundEndings} of ${totalEndings} endings.</p>` : ''}
      </div>
    </section>
    <section class="shelf" aria-labelledby="h-stories"><h2 id="h-stories">Stories</h2><div class="grid">${main.map(card).join('')}</div></section>
    ${legacy.length ? `<section class="shelf" aria-labelledby="h-classic"><h2 id="h-classic">Classic shorts <small>the original 2025 collection — quick, five-minute branches</small></h2><div class="grid grid-small">${legacy.map(card).join('')}</div></section>` : ''}
    <section class="about">
      <h2>How it works</h2>
      <div class="how">
        <div><b>Choices echo</b><p>Stories track trust, supplies, noise and more. Something you did in chapter one can open — or close — a door in chapter four.</p></div>
        <div><b>Collect endings</b><p>Every story has between six and ten endings: good, bad and secret. The path map shows where you've been and how much is left.</p></div>
        <div><b>Play your way</b><p>Text speed, instant mode, reduced motion, keyboard play (1–9, Space, Z to undo), three save slots and a hardcore mode with no going back.</p></div>
      </div>
    </section>`;
  paintCoversLazily();
}

function sheet(id: string): void {
  const m = library.find((x) => x.id === id);
  if (!m) return;
  const p = progress(id);
  const auto = readSave(id, 'auto');
  const chapters = m.chapters.filter((c) => p.chapters[c.n]);
  const back = document.createElement('div');
  back.className = 'modal-backdrop';
  back.innerHTML = `<div class="modal card sheet" role="dialog" aria-modal="true" aria-labelledby="sheet-title">
    <div class="sheet-cover">${paint(coverScene(m), { palette: m.palette, skin: m.skin })}</div>
    <p class="genre">${esc(m.genre)} · ~${m.minutes} min per path · ${m.words.toLocaleString()} words</p>
    <h2 id="sheet-title">${esc(m.title)}</h2>
    <p>${esc(m.blurb)}</p>
    <div class="row">
      ${auto ? `<a class="btn btn-primary" href="#/play/${m.id}?continue=1">Continue</a><a class="btn" href="#/play/${m.id}?new=1">New game</a>` : `<a class="btn btn-primary" href="#/play/${m.id}">Play</a>`}
      ${Object.keys(p.routes).length ? '<button class="btn" data-map>Path map</button>' : ''}
    </div>
    ${p.completions && chapters.length > 1 ? `<h3>Chapter select</h3><div class="chips">${chapters.map((c) => `<a class="chip" href="#/play/${m.id}?chapter=${c.n}">${c.n}. ${esc(c.title)}</a>`).join('')}</div>` : ''}
    <h3>Endings <small class="tabular">${Object.keys(p.endings).length}/${m.endings.length}</small></h3>
    <ul class="endings">${m.endings.map((e) => (p.endings[e.id] ? `<li class="got e-${e.kind}"><span>${kindIcon[e.kind] ?? '◆'}</span>${esc(e.title)}</li>` : `<li class="locked" aria-label="Locked ending"><span>?</span>???</li>`)).join('')}</ul>
    ${m.achievements.length ? `<h3>Achievements <small class="tabular">${Object.keys(p.achievements).length}/${m.achievements.length}</small></h3><ul class="achievements">${m.achievements.map((a) => (p.achievements[a.id] ? `<li class="got"><b>🏆 ${esc(a.title)}</b><small>${esc(a.desc)}</small></li>` : `<li class="locked"><b>🔒 Hidden achievement</b></li>`)).join('')}</ul>` : ''}
    <button class="btn btn-ghost" data-close>Close</button>
  </div>`;
  back.addEventListener('click', (e) => {
    const t = e.target as HTMLElement;
    if (t === back || t.closest('[data-close]') || t.closest('a')) back.remove();
    if (t.closest('[data-map]')) {
      const routes = Object.values(p.routes);
      showPathMap(m, routes[routes.length - 1] ?? [], 'Everywhere you have been');
    }
  });
  back.addEventListener('keydown', (e) => e.key === 'Escape' && back.remove());
  document.body.append(back);
  back.querySelector<HTMLElement>('.btn')?.focus();
}

async function play(id: string, params: URLSearchParams): Promise<void> {
  const lib = await loadLibrary();
  const meta = lib.find((m) => m.id === id);
  if (!meta) {
    toast('Story not found');
    location.hash = '#/';
    return;
  }
  const json = await (await fetch(`${BASE}stories/${id}.json`)).text();
  document.title = `${meta.title} — Choicebound`;
  document.body.classList.add('playing');
  const load = params.has('continue') ? readSave(id, 'auto') : null;
  const chapterState = params.get('chapter') ? progress(id).chapters[params.get('chapter')!] : undefined;
  dispose = await playStory(view, {
    meta,
    json,
    load,
    chapterState,
    onExit: () => (location.hash = '#/'),
    onRestart: () => {
      location.hash = `#/play/${id}?new=${Date.now()}`;
    },
  });
}

async function route(): Promise<void> {
  dispose?.();
  dispose = null;
  document.body.classList.remove('playing');
  document.querySelectorAll('.modal-backdrop').forEach((m) => m.remove());
  const [path, query] = location.hash.replace(/^#/, '').split('?');
  const params = new URLSearchParams(query);
  const m = path.match(/^\/play\/([\w-]+)/);
  if (m) {
    // Story start runs its own cinematic intro, so it isn't wrapped in a view transition.
    view.innerHTML = '';
    await play(m[1], params);
    return;
  }
  const vt = (document as Document & { startViewTransition?: (cb: () => Promise<void>) => unknown }).startViewTransition;
  if (vt && !matchMedia('(prefers-reduced-motion: reduce)').matches) vt.call(document, home);
  else await home();
  if (!m) window.scrollTo(0, 0);
}

document.addEventListener('click', (e) => {
  const open = (e.target as HTMLElement).closest<HTMLElement>('[data-open]');
  if (open) sheet(open.dataset.open!);
});
window.addEventListener('hashchange', () => void route());
void route();
