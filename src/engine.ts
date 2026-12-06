// Thin, testable wrapper around the inkjs runtime: turns Ink output + tags into "pages",
// keeps an undo stack of state snapshots, records the route through the story's knots.
import { Story } from 'inkjs';
import type { Page } from './progress';

export interface StoryMeta {
  id: string;
  legacy: boolean;
  title: string;
  genre: string;
  skin: string;
  blurb: string;
  palette: string[];
  hud: { var: string; label: string; max: number }[];
  items: { var: string; label: string }[];
  endings: { id: string; title: string; kind: string }[];
  achievements: { id: string; title: string; desc: string }[];
  chapters: { n: number; title: string }[];
  scenes: string[];
  graph: Record<string, string[]>;
  words: number;
  minutes: number;
  images: Record<string, string>;
}

export interface Choice {
  index: number;
  text: string;
}

export interface Beat {
  page: Page;
  choices: Choice[];
  sfx: string[];
  ending?: { id: string; title: string; kind: string };
  achievements: { id: string; title: string; desc: string }[];
  chapter?: { n: number; title: string };
}

const parseTag = (t: string): [string, string] => {
  const i = t.indexOf(':');
  return i < 0 ? [t.trim(), ''] : [t.slice(0, i).trim(), t.slice(i + 1).trim()];
};

export class StoryRunner {
  story: Story;
  route: string[] = [];
  private visits = new Map<string, number>();
  private undo: { state: string; page: Page; route: string[] }[] = [];
  scene?: string;
  mood?: string;
  music?: string;
  chapterLabel?: string;

  constructor(json: string | object, public meta: StoryMeta) {
    this.story = new Story(json as string);
  }

  /** Continue until the next choice point and package everything as one Beat. */
  next(): Beat {
    const paragraphs: string[] = [];
    const sfx: string[] = [];
    const achievements: Beat['achievements'] = [];
    let ending: Beat['ending'];
    let chapter: Beat['chapter'];
    const visit = () => {
      const k = this.story.state.currentPathString?.split('.')[0];
      if (k && k in this.meta.graph && this.route[this.route.length - 1] !== k) this.route.push(k);
    };
    visit();
    while (this.story.canContinue) {
      const text = this.story.Continue() ?? '';
      visit();
      for (const tag of this.story.currentTags ?? []) {
        const [k, v] = parseTag(tag);
        if (k === 'scene') this.scene = v;
        else if (k === 'mood') this.mood = v || undefined;
        else if (k === 'music') this.music = v;
        else if (k === 'sfx') sfx.push(v);
        else if (k === 'ending') {
          const [id, title, kind] = v.split(';').map((s) => s.trim());
          ending = { id, title: title ?? id, kind: kind || 'neutral' };
        } else if (k === 'achievement') {
          const [id, title, desc] = v.split(';').map((s) => s.trim());
          achievements.push({ id, title: title ?? id, desc: desc ?? '' });
        } else if (k === 'chapter') {
          const [n, title] = v.split(';').map((s) => s.trim());
          chapter = { n: Number(n), title: title ?? '' };
          this.chapterLabel = `Chapter ${n}${title ? ' · ' + title : ''}`;
        }
      }
      const t = text.trim();
      if (t) paragraphs.push(t);
    }
    // Knots whose visit count grew but weren't seen via the path string (e.g. a final knot at END).
    for (const k of Object.keys(this.meta.graph)) {
      const n = this.story.state.VisitCountAtPathString(k) ?? 0;
      if (n > (this.visits.get(k) ?? 0) && !this.route.slice(-3).includes(k)) this.route.push(k);
      this.visits.set(k, n);
    }
    return {
      page: { paragraphs, scene: this.scene, mood: this.mood, music: this.music, chapter: this.chapterLabel },
      choices: this.story.currentChoices.map((c) => ({ index: c.index, text: c.text })),
      sfx,
      ending,
      achievements,
      chapter,
    };
  }

  choose(index: number, currentPage: Page): void {
    this.undo.push({ state: this.story.state.toJson(), page: currentPage, route: [...this.route] });
    if (this.undo.length > 50) this.undo.shift();
    this.story.ChooseChoiceIndex(index);
  }

  get canUndo(): boolean {
    return this.undo.length > 0;
  }

  /** Restore the state before the last choice; returns the page to redisplay. */
  back(): Page | null {
    const u = this.undo.pop();
    if (!u) return null;
    this.story.state.LoadJson(u.state);
    this.route = u.route;
    this.syncVisits();
    this.restoreView(u.page);
    return u.page;
  }

  restoreView(page: Page): void {
    this.scene = page.scene;
    this.mood = page.mood;
    this.music = page.music;
    this.chapterLabel = page.chapter;
  }

  load(stateJson: string, page: Page, route: string[]): void {
    this.story.state.LoadJson(stateJson);
    this.route = route;
    this.undo = [];
    this.syncVisits();
    this.restoreView(page);
  }

  private syncVisits(): void {
    this.visits.clear();
    for (const k of Object.keys(this.meta.graph)) this.visits.set(k, this.story.state.VisitCountAtPathString(k) ?? 0);
  }

  saveState(): string {
    return this.story.state.toJson();
  }

  variable(name: string): unknown {
    try {
      return this.story.variablesState.$(name);
    } catch {
      return undefined;
    }
  }

  get currentChoices(): Choice[] {
    return this.story.currentChoices.map((c) => ({ index: c.index, text: c.text }));
  }

  /** Stable id of a choice point, for "x% of players chose this". */
  choicePointId(): string {
    const ch = this.story.currentChoices[0];
    return `${this.meta.id}:${ch?.sourcePath ?? this.story.state.currentPathString ?? 'start'}`;
  }
}
