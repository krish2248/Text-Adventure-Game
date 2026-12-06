// Saves and long-term progress, all in localStorage (versioned so old saves can be migrated).
import { store } from './kit/kit';

export const SAVE_VERSION = 1;

export interface Page {
  paragraphs: string[];
  scene?: string;
  mood?: string;
  music?: string;
  chapter?: string;
}

export interface SaveGame {
  v: number;
  storyId: string;
  state: string; // ink state JSON
  page: Page;
  route: string[];
  time: number;
  label: string;
  hardcore: boolean;
}

const saveKey = (storyId: string, slot: string) => `ta:save:${storyId}:${slot}`;

export function writeSave(slot: 'auto' | '1' | '2' | '3', save: Omit<SaveGame, 'v' | 'time'>): void {
  store.set(saveKey(save.storyId, slot), { ...save, v: SAVE_VERSION, time: Date.now() });
}

export function readSave(storyId: string, slot: string): SaveGame | null {
  const s = store.get<SaveGame | null>(saveKey(storyId, slot), null);
  return s && s.v === SAVE_VERSION ? s : null;
}

export function deleteSave(storyId: string, slot: string): void {
  try {
    localStorage.removeItem(saveKey(storyId, slot));
  } catch {
    /* ignore */
  }
}

export interface StoryProgress {
  endings: Record<string, number>; // id -> first time found
  achievements: Record<string, number>;
  chapters: Record<string, string>; // chapter number -> ink state JSON at chapter start
  completions: number;
  starts: number;
  routes: Record<string, string[]>; // ending id -> route that reached it (latest)
}

const empty = (): StoryProgress => ({ endings: {}, achievements: {}, chapters: {}, completions: 0, starts: 0, routes: {} });

export function progress(storyId: string): StoryProgress {
  const all = store.get<Record<string, StoryProgress>>('ta:progress', {});
  return { ...empty(), ...all[storyId] };
}

export function updateProgress(storyId: string, fn: (p: StoryProgress) => void): StoryProgress {
  const all = store.get<Record<string, StoryProgress>>('ta:progress', {});
  const p = { ...empty(), ...all[storyId] };
  fn(p);
  all[storyId] = p;
  store.set('ta:progress', all);
  return p;
}

export interface Settings {
  speed: 'slow' | 'normal' | 'fast' | 'instant';
  textSize: number; // rem multiplier
  motion: 'auto' | 'off';
  hardcore: boolean;
  effects: boolean;
}

export const settings = (): Settings => ({ speed: 'normal', textSize: 1, motion: 'auto', hardcore: false, effects: true, ...store.get<Partial<Settings>>('ta:settings', {}) });
export const saveSettings = (s: Settings) => store.set('ta:settings', s);
export const CPS: Record<Settings['speed'], number> = { slow: 35, normal: 75, fast: 180, instant: Infinity };
