import { settings, saveSettings, type Settings } from './progress';
import { getVolumes, setVolumes } from './sound';
import { setVolume, getVolume, setTheme, currentTheme } from './kit/kit';

export function applySettings(): void {
  const s = settings();
  document.documentElement.style.setProperty('--text-scale', String(s.textSize));
  document.documentElement.dataset.motion = s.motion;
}

export function openSettings(onChange?: () => void): void {
  const s = settings();
  const v = getVolumes();
  const back = document.createElement('div');
  back.className = 'modal-backdrop';
  back.innerHTML = `<form class="modal card settings" role="dialog" aria-modal="true" aria-labelledby="set-title">
    <h2 id="set-title">Settings</h2>
    <fieldset><legend>Text speed</legend>
      ${(['slow', 'normal', 'fast', 'instant'] as const).map((k) => `<label class="pill"><input type="radio" name="speed" value="${k}" ${s.speed === k ? 'checked' : ''}> ${k[0].toUpperCase() + k.slice(1)}</label>`).join('')}
    </fieldset>
    <label>Text size <input type="range" name="textSize" min="0.85" max="1.4" step="0.05" value="${s.textSize}"></label>
    <label>Master volume <input type="range" name="master" min="0" max="1" step="0.05" value="${getVolume()}"></label>
    <label>Ambience <input type="range" name="music" min="0" max="1" step="0.05" value="${v.music}"></label>
    <label>Sound effects <input type="range" name="sfx" min="0" max="1" step="0.05" value="${v.sfx}"></label>
    <label class="check"><input type="checkbox" name="effects" ${s.effects ? 'checked' : ''}> Weather & particle effects</label>
    <label class="check"><input type="checkbox" name="motionOff" ${s.motion === 'off' ? 'checked' : ''}> Reduce motion (no zoom, no typewriter)</label>
    <label class="check"><input type="checkbox" name="hardcore" ${s.hardcore ? 'checked' : ''}> Hardcore for new games (no undo, no manual saves)</label>
    <label>Interface theme <select name="theme">${['light', 'neon', 'paper', 'terminal'].map((t) => `<option ${currentTheme() === t ? 'selected' : ''}>${t}</option>`).join('')}</select></label>
    <div class="row"><button class="btn btn-primary" type="button" data-close>Done</button></div>
  </form>`;
  const form = back.querySelector('form')!;
  form.addEventListener('input', () => {
    const fd = new FormData(form);
    const next: Settings = {
      speed: fd.get('speed') as Settings['speed'],
      textSize: Number(fd.get('textSize')),
      motion: fd.get('motionOff') ? 'off' : 'auto',
      hardcore: Boolean(fd.get('hardcore')),
      effects: Boolean(fd.get('effects')),
    };
    saveSettings(next);
    setVolume(Number(fd.get('master')));
    setVolumes({ music: Number(fd.get('music')), sfx: Number(fd.get('sfx')) });
    if (fd.get('theme') !== currentTheme()) setTheme('text-adventure', String(fd.get('theme')));
    applySettings();
    onChange?.();
  });
  const close = () => back.remove();
  back.addEventListener('click', (e) => (e.target === back || (e.target as HTMLElement).closest('[data-close]')) && close());
  back.addEventListener('keydown', (e) => e.key === 'Escape' && close());
  document.body.append(back);
  form.querySelector<HTMLElement>('input')?.focus();
}
