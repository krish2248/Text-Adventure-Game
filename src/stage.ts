import { paint, prettyLocation } from './art';
import { Particles } from './fx';
import { playBed, playSfx, uiSound, stopBed, SFX } from './sound';
import { StoryRunner, type Beat, type StoryMeta } from './engine';
import { writeSave, readSave, updateProgress, deleteSave, settings, CPS, type Page, type SaveGame } from './progress';
import { prefersReducedMotion, toast, reportProgress } from './kit/kit';
import { recordChoice, track } from './telemetry';
import { showPathMap } from './pathmap';
import { openSettings } from './settings-ui';

const esc = (s: string) => s.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]!);
const motionOff = () => prefersReducedMotion() || settings().motion === 'off';
const wait = (ms: number) => new Promise((r) => setTimeout(r, motionOff() ? 0 : ms));
const BASE = import.meta.env.BASE_URL;

export interface StageOpts {
  meta: StoryMeta;
  json: string;
  load?: SaveGame | null;
  chapterState?: string;
  onExit: () => void;
  onRestart: () => void;
}

export async function playStory(root: HTMLElement, opts: StageOpts): Promise<() => void> {
  const { meta } = opts;
  const runner = new StoryRunner(opts.json, meta);
  const hardcore = opts.load?.hardcore ?? settings().hardcore;
  root.innerHTML = `
  <div class="stage" data-skin="${meta.skin}" tabindex="-1">
    <div class="bg" aria-hidden="true"><div class="layer"></div><div class="layer"></div></div>
    <canvas class="fx" aria-hidden="true"></canvas>
    <div class="fog" aria-hidden="true"></div><div class="grade" aria-hidden="true"></div>
    <div class="flashlight" aria-hidden="true"></div><div class="grain" aria-hidden="true"></div><div class="scan" aria-hidden="true"></div>
    <div class="skin-overlay" aria-hidden="true"></div>
    <header class="hud">
      <button class="hud-btn" data-act="home" title="Library (Esc)" aria-label="Back to library">←</button>
      <div class="hud-title"><b>${esc(meta.title)}</b><span class="hud-chapter"></span></div>
      <div class="hud-stats" aria-label="Status"></div>
      <div class="hud-items" aria-label="Inventory"></div>
      <div class="hud-actions">
        <button class="hud-btn" data-act="undo" title="Undo last choice (Z)" aria-label="Undo last choice" ${hardcore ? 'hidden' : ''}>↶</button>
        <button class="hud-btn" data-act="saves" title="Save / load" aria-label="Save or load">⛁</button>
        <button class="hud-btn" data-act="map" title="Your path so far" aria-label="Path map">⌘</button>
        <button class="hud-btn" data-act="settings" title="Settings" aria-label="Settings">⚙</button>
        <button class="hud-btn" data-act="fullscreen" title="Fullscreen (F)" aria-label="Toggle fullscreen">⛶</button>
      </div>
    </header>
    <div class="caption" aria-hidden="true"></div>
    <section class="panel" aria-live="polite">
      <div class="crowd" hidden></div>
      <div class="text"></div>
      <div class="choices" role="group" aria-label="Choices"></div>
      <p class="skip-hint" aria-hidden="true">Tap or press Space to skip</p>
    </section>
  </div>`;
  const stage = root.querySelector<HTMLElement>('.stage')!;
  const layers = [...stage.querySelectorAll<HTMLElement>('.bg .layer')];
  const textEl = stage.querySelector<HTMLElement>('.text')!;
  const choicesEl = stage.querySelector<HTMLElement>('.choices')!;
  const panel = stage.querySelector<HTMLElement>('.panel')!;
  const caption = stage.querySelector<HTMLElement>('.caption')!;
  const particles = new Particles(stage.querySelector('canvas')!);
  particles.onLightning = () => SFX.thunder();
  let front = 0;
  let shownScene: string | undefined;
  let typing: { skip: () => void } | null = null;
  let currentPage: Page = { paragraphs: [] };
  let busy = false;
  let ended = false;
  let disposed = false;

  updateProgress(meta.id, (p) => p.starts++);
  track('story_start', meta.id);

  // ---------------------------------------------------------------- scenery
  function setScene(scene: string | undefined, mood: string | undefined, instant = false): void {
    const key = `${scene}|${mood}`;
    if (key === shownScene) return;
    shownScene = key;
    const next = layers[1 - front];
    const img = scene && meta.images[scene];
    if (img) next.innerHTML = `<picture><source type="image/avif" srcset="${BASE}img/${meta.id}/${img}-1080.avif 1080w, ${BASE}img/${meta.id}/${img}-1920.avif 1920w"><img alt="" src="${BASE}img/${meta.id}/${img}-1920.webp" srcset="${BASE}img/${meta.id}/${img}-1080.webp 1080w, ${BASE}img/${meta.id}/${img}-1920.webp 1920w" sizes="100vw"></picture>`;
    else next.innerHTML = paint(scene ?? meta.id, { mood, palette: meta.palette, skin: meta.skin });
    const dirs = ['kb-a', 'kb-b', 'kb-c', 'kb-d'];
    next.className = `layer ${dirs[Math.floor(Math.random() * dirs.length)]}`;
    void next.offsetWidth;
    next.classList.add('on');
    if (instant) next.classList.add('instant');
    layers[front].classList.remove('on');
    front = 1 - front;
    stage.dataset.mood = mood ?? '';
    particles.setMood(settings().effects ? mood : undefined);
    if (scene) {
      caption.textContent = prettyLocation(scene);
      caption.classList.remove('show');
      void caption.offsetWidth;
      caption.classList.add('show');
    }
  }

  // ---------------------------------------------------------------- HUD
  function renderHud(): void {
    const stats = stage.querySelector<HTMLElement>('.hud-stats')!;
    let critical = false;
    stats.innerHTML = meta.hud
      .map((h) => {
        const v = Number(runner.variable(h.var) ?? 0);
        const pct = Math.max(0, Math.min(100, (v / h.max) * 100));
        if (pct <= 25 && /health|sanity|warmth|oxygen|stamina|life/.test(h.var)) critical = true;
        return `<div class="stat ${pct <= 25 ? 'low' : ''}" title="${esc(h.label)}: ${v}/${h.max}"><span>${esc(h.label)}</span><i style="--v:${pct}%"></i></div>`;
      })
      .join('');
    stage.classList.toggle('critical', critical);
    const items = meta.items.filter((it) => {
      const v = runner.variable(it.var);
      return v === true || (typeof v === 'number' && v > 0);
    });
    stage.querySelector<HTMLElement>('.hud-items')!.innerHTML = items.map((it) => `<span class="item">${esc(it.label)}</span>`).join('');
    stage.querySelector<HTMLElement>('.hud-chapter')!.textContent = runner.chapterLabel ?? '';
    (stage.querySelector('[data-act="undo"]') as HTMLButtonElement).disabled = !runner.canUndo || ended;
    if (meta.skin === 'survival') {
      const heading = Number(runner.variable('heading') ?? (runner.route.length * 37) % 360);
      const warm = runner.variable('warmth');
      stage.querySelector<HTMLElement>('.skin-overlay')!.innerHTML = `<div class="compass"><div class="compass-strip" style="--h:${heading}">${'N · NE · E · SE · S · SW · W · NW · '.repeat(3)}</div></div>${warm !== undefined ? `<div class="thermo">${Math.round(-8 + Number(warm) * 1.8)}°C</div>` : ''}`;
    }
  }

  function skinOverlay(): void {
    const ov = stage.querySelector<HTMLElement>('.skin-overlay')!;
    if (meta.skin === 'footage') {
      ov.innerHTML = `<div class="rec"><i></i>REC</div><div class="tc tabular"></div><div class="vhs-date">OCT 31 1998</div><div class="corners"></div>`;
      const tc = ov.querySelector<HTMLElement>('.tc')!;
      const t0 = Date.now();
      const tick = () => {
        if (disposed) return;
        const s = Math.floor((Date.now() - t0) / 1000);
        tc.textContent = `▶ ${String(Math.floor(s / 3600)).padStart(2, '0')}:${String(Math.floor(s / 60) % 60).padStart(2, '0')}:${String(s % 60).padStart(2, '0')}`;
        setTimeout(tick, 1000);
      };
      tick();
    } else if (meta.skin === 'crt') ov.innerHTML = `<div class="crt-head">KS-OS v4.1 · TERMINAL LINK ESTABLISHED</div>`;
    else if (meta.skin === 'noir') ov.innerHTML = `<div class="blinds"></div>`;
  }

  // ---------------------------------------------------------------- text
  function typeParagraphs(paragraphs: string[]): Promise<void> {
    textEl.innerHTML = '';
    const cps = CPS[settings().speed];
    const instant = cps === Infinity || motionOff();
    const ps = paragraphs.map((t, i) => {
      const p = document.createElement('p');
      if (i === 0 && meta.skin === 'parchment') p.classList.add('dropcap');
      const sr = document.createElement('span');
      sr.className = 'sr-only';
      sr.textContent = t;
      const vis = document.createElement('span');
      vis.setAttribute('aria-hidden', 'true');
      p.append(sr, vis);
      textEl.append(p);
      return { vis, t };
    });
    if (instant) {
      ps.forEach(({ vis, t }) => (vis.textContent = t));
      return Promise.resolve();
    }
    panel.classList.add('is-typing');
    return new Promise((resolve) => {
      let pi = 0;
      let n = 0;
      let last = performance.now();
      let raf = 0;
      const done = () => {
        cancelAnimationFrame(raf);
        ps.forEach(({ vis, t }) => (vis.textContent = t));
        panel.classList.remove('is-typing');
        typing = null;
        resolve();
      };
      typing = { skip: done };
      const step = (now: number) => {
        n += ((now - last) / 1000) * cps;
        last = now;
        while (pi < ps.length && n >= ps[pi].t.length) {
          ps[pi].vis.textContent = ps[pi].t;
          n -= ps[pi].t.length;
          pi++;
          n -= cps * 0.25; // a breath between paragraphs
        }
        if (pi >= ps.length) return done();
        if (n > 0) ps[pi].vis.textContent = ps[pi].t.slice(0, Math.floor(n));
        panel.scrollTop = panel.scrollHeight;
        raf = requestAnimationFrame(step);
      };
      raf = requestAnimationFrame(step);
    });
  }

  async function showChoices(beat: Beat): Promise<void> {
    choicesEl.innerHTML = '';
    beat.choices.forEach((c, i) => {
      const b = document.createElement('button');
      b.className = 'choice';
      b.style.setProperty('--i', String(i));
      b.innerHTML = `<kbd aria-hidden="true">${i + 1}</kbd><span>${esc(c.text)}</span>`;
      b.addEventListener('click', () => void choose(c.index, b));
      b.addEventListener('pointerenter', () => uiSound.hover());
      choicesEl.append(b);
    });
    choicesEl.classList.remove('out');
    choicesEl.classList.add('in');
    if (beat.choices.length) (choicesEl.firstElementChild as HTMLElement | null)?.focus({ preventScroll: true });
  }

  // ---------------------------------------------------------------- flow
  async function present(beat: Beat, first = false): Promise<void> {
    currentPage = beat.page;
    setScene(beat.page.scene, beat.page.mood, first);
    playBed(beat.page.music);
    beat.sfx.forEach((s, i) => setTimeout(() => playSfx(s), 250 + i * 400));
    renderHud();
    panel.classList.remove('rise');
    void panel.offsetWidth;
    panel.classList.add('rise');
    panel.scrollTop = 0;
    if (beat.chapter) {
      const p = updateProgress(meta.id, (pr) => {
        if (!pr.chapters[beat.chapter!.n]) pr.chapters[beat.chapter!.n] = runner.saveState();
      });
      void p;
      track('chapter', meta.id, String(beat.chapter.n));
      await chapterCard(beat.chapter);
    }
    beat.achievements.forEach((a) => {
      let fresh = false;
      updateProgress(meta.id, (p) => {
        if (!p.achievements[a.id]) (p.achievements[a.id] = Date.now()), (fresh = true);
      });
      if (fresh) setTimeout(() => toast(`🏆 Achievement: ${a.title}`, 3500), 600);
    });
    await typeParagraphs(beat.page.paragraphs);
    if (disposed) return;
    if (beat.ending) return endingCard(beat.ending);
    if (!beat.choices.length) return endingCard({ id: '_end', title: 'The End', kind: 'neutral' });
    await showChoices(beat);
    autosave();
  }

  function autosave(): void {
    writeSave('auto', { storyId: meta.id, state: runner.saveState(), page: currentPage, route: runner.route, label: runner.chapterLabel ?? meta.title, hardcore });
    reportProgress('text-adventure', { continueUrl: `${location.pathname}#/play/${meta.id}?continue=1`, continueLabel: `Continue ${meta.title}` });
  }

  async function choose(index: number, btn?: HTMLElement): Promise<void> {
    if (busy || ended) return;
    if (typing) return typing.skip();
    busy = true;
    uiSound.choose();
    btn?.classList.add('picked');
    const pointId = runner.choicePointId();
    const choiceText = runner.currentChoices.find((c) => c.index === index)?.text ?? '';
    choicesEl.classList.remove('in');
    choicesEl.classList.add('out');
    await wait(280);
    runner.choose(index, currentPage);
    const beat = runner.next();
    void recordChoice(pointId, index).then((share) => {
      if (share == null) return;
      const crowd = stage.querySelector<HTMLElement>('.crowd')!;
      crowd.hidden = false;
      crowd.textContent = `${Math.round(share * 100)}% of players chose “${choiceText}”.`;
      setTimeout(() => (crowd.hidden = true), 6000);
    });
    await present(beat);
    busy = false;
  }

  async function chapterCard(ch: { n: number; title: string }): Promise<void> {
    const card = document.createElement('div');
    card.className = 'chapter-card';
    card.innerHTML = `<span>Chapter ${ch.n}</span><h2>${esc(ch.title)}</h2>`;
    stage.append(card);
    uiSound.page();
    await wait(1900);
    card.classList.add('out');
    await wait(500);
    card.remove();
  }

  function endingCard(e: { id: string; title: string; kind: string }): void {
    ended = true;
    choicesEl.innerHTML = '';
    let total = 0;
    const p = updateProgress(meta.id, (pr) => {
      if (e.id !== '_end' && !pr.endings[e.id]) pr.endings[e.id] = Date.now();
      pr.completions++;
      pr.routes[e.id] = [...runner.route];
    });
    total = meta.endings.length;
    const found = Object.keys(p.endings).length;
    deleteSave(meta.id, 'auto');
    track('ending', meta.id, e.id);
    reportProgress('text-adventure', { best: `${found} endings found`, continueUrl: undefined, continueLabel: undefined });
    uiSound.ending();
    renderHud();
    const card = document.createElement('div');
    card.className = `ending-card ending-${e.kind}`;
    card.innerHTML = `
      <p class="ending-kicker">${e.kind === 'good' ? 'A good ending' : e.kind === 'bad' ? 'A bad ending' : e.kind === 'secret' ? 'A secret ending' : 'An ending'}</p>
      <h2>${esc(e.title)}</h2>
      ${total ? `<p class="ending-count tabular">${found} / ${total} endings found</p>` : ''}
      <div class="ending-actions">
        <button class="btn btn-primary" data-e="map">See your path</button>
        <button class="btn" data-e="again">Play again</button>
        ${!hardcore && runner.canUndo ? '<button class="btn" data-e="undo">Go back one choice</button>' : ''}
        <button class="btn btn-ghost" data-e="home">Library</button>
      </div>`;
    panel.append(card);
    card.addEventListener('click', (ev) => {
      const act = (ev.target as HTMLElement).closest('button')?.dataset.e;
      if (act === 'map') showPathMap(meta, runner.route, e.title);
      if (act === 'again') opts.onRestart();
      if (act === 'home') opts.onExit();
      if (act === 'undo') {
        card.remove();
        ended = false;
        void undo();
      }
    });
    (card.querySelector('button') as HTMLButtonElement).focus();
  }

  async function undo(): Promise<void> {
    if (busy || hardcore || !runner.canUndo) return;
    busy = true;
    ended = false;
    stage.querySelector('.ending-card')?.remove();
    const page = runner.back();
    if (page) {
      currentPage = page;
      shownScene = undefined;
      setScene(page.scene, page.mood);
      renderHud();
      await typeParagraphs(page.paragraphs);
      await showChoices({ page, choices: runner.currentChoices, sfx: [], achievements: [] });
      autosave();
      toast('Went back one choice');
    }
    busy = false;
  }

  // ---------------------------------------------------------------- menus
  function savesMenu(): void {
    const back = document.createElement('div');
    back.className = 'modal-backdrop';
    const slot = (s: string) => {
      const sv = readSave(meta.id, s);
      return `<li><div><b>${s === 'auto' ? 'Autosave' : 'Slot ' + s}</b><small>${sv ? `${esc(sv.label)} · ${new Date(sv.time).toLocaleString()}` : 'Empty'}</small></div>
        <div>${s !== 'auto' && !ended ? `<button class="btn btn-sm" data-save="${s}">Save</button>` : ''}${sv ? `<button class="btn btn-sm" data-load="${s}">Load</button>` : ''}</div></li>`;
    };
    back.innerHTML = `<div class="modal card" role="dialog" aria-modal="true" aria-label="Save and load"><h2>Save / load</h2><ul class="slots">${['auto', '1', '2', '3'].map(slot).join('')}</ul><button class="btn" data-close>Close</button></div>`;
    back.addEventListener('click', async (ev) => {
      const t = ev.target as HTMLElement;
      if (t === back || t.closest('[data-close]')) return back.remove();
      const s = t.closest<HTMLElement>('[data-save]')?.dataset.save;
      const l = t.closest<HTMLElement>('[data-load]')?.dataset.load;
      if (s) {
        writeSave(s as '1', { storyId: meta.id, state: runner.saveState(), page: currentPage, route: runner.route, label: runner.chapterLabel ?? meta.title, hardcore });
        toast(`Saved to slot ${s}`);
        back.remove();
      }
      if (l) {
        const sv = readSave(meta.id, l);
        if (sv) {
          back.remove();
          await loadSave(sv);
          toast('Loaded');
        }
      }
    });
    back.addEventListener('keydown', (e) => e.key === 'Escape' && back.remove());
    document.body.append(back);
    back.querySelector<HTMLElement>('button')?.focus();
  }

  async function loadSave(sv: SaveGame): Promise<void> {
    runner.load(sv.state, sv.page, sv.route);
    stage.querySelector('.ending-card')?.remove();
    ended = false;
    currentPage = sv.page;
    shownScene = undefined;
    setScene(sv.page.scene, sv.page.mood, true);
    playBed(sv.page.music);
    renderHud();
    await typeParagraphs(sv.page.paragraphs);
    await showChoices({ page: sv.page, choices: runner.currentChoices, sfx: [], achievements: [] });
  }

  stage.querySelector('.hud')!.addEventListener('click', (ev) => {
    const act = (ev.target as HTMLElement).closest<HTMLElement>('[data-act]')?.dataset.act;
    if (act === 'home') opts.onExit();
    if (act === 'undo') void undo();
    if (act === 'saves') savesMenu();
    if (act === 'map') showPathMap(meta, runner.route, 'Your path so far');
    if (act === 'settings') openSettings(() => particles.setMood(settings().effects ? runner.mood : undefined));
    if (act === 'fullscreen') toggleFullscreen();
  });

  function toggleFullscreen(): void {
    if (document.fullscreenElement) void document.exitFullscreen();
    else void stage.requestFullscreen?.().catch(() => toast('Fullscreen not available'));
  }

  panel.addEventListener('click', (e) => {
    if (typing && !(e.target as HTMLElement).closest('button')) typing.skip();
  });
  const onKey = (e: KeyboardEvent) => {
    if (document.querySelector('.modal-backdrop') || e.ctrlKey || e.metaKey || e.altKey) return;
    if ((e.key === ' ' || e.key === 'Enter') && typing) {
      e.preventDefault();
      typing.skip();
    } else if (/^[1-9]$/.test(e.key)) {
      const b = choicesEl.querySelectorAll<HTMLElement>('.choice')[Number(e.key) - 1];
      b?.click();
    } else if (e.key === 'z' || e.key === 'Z' || e.key === 'Backspace') void undo();
    else if (e.key === 'f' || e.key === 'F') toggleFullscreen();
    else if (e.key === 'Escape') opts.onExit();
  };
  window.addEventListener('keydown', onKey);
  const onMove = (e: PointerEvent) => {
    stage.style.setProperty('--fx', `${e.clientX}px`);
    stage.style.setProperty('--fy', `${e.clientY}px`);
  };
  stage.addEventListener('pointermove', onMove);

  // ---------------------------------------------------------------- start
  skinOverlay();
  if (opts.load) await loadSave(opts.load);
  else {
    if (opts.chapterState) runner.story.state.LoadJson(opts.chapterState);
    await present(runner.next(), true);
  }
  stage.focus({ preventScroll: true });

  return () => {
    disposed = true;
    typing?.skip();
    window.removeEventListener('keydown', onKey);
    stopBed();
    particles.setMood(undefined);
    if (document.fullscreenElement) void document.exitFullscreen();
  };
}
