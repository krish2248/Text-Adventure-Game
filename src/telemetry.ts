// Optional, anonymous Supabase hooks. Off unless VITE_SUPABASE_URL + VITE_SUPABASE_ANON_KEY
// are set at build time (schema: supabase/schema.sql).
//  - recordChoice(): increments a choice counter and returns the share of players who made
//    the same choice — shown only AFTER the player has chosen, and only once 20+ people have.
//  - track(): funnel events (story_start, chapter, ending) for drop-off analysis.
const URL_ = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const KEY = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;
const on = () => Boolean(URL_ && KEY);
const headers = () => ({ apikey: KEY!, Authorization: `Bearer ${KEY}`, 'Content-Type': 'application/json' });

export async function recordChoice(point: string, choice: number): Promise<number | null> {
  if (!on()) return null;
  try {
    const r = await fetch(`${URL_}/rest/v1/rpc/record_choice`, { method: 'POST', headers: headers(), body: JSON.stringify({ p_point: point, p_choice: choice }) });
    const rows = (await r.json()) as { choice: number; n: number }[];
    const total = rows.reduce((s, x) => s + x.n, 0);
    if (total < 20) return null;
    return (rows.find((x) => x.choice === choice)?.n ?? 0) / total;
  } catch {
    return null;
  }
}

let sid = '';
export function track(event: string, story: string, detail = ''): void {
  if (!on()) return;
  sid ||= crypto.randomUUID();
  void fetch(`${URL_}/rest/v1/story_events`, { method: 'POST', headers: { ...headers(), Prefer: 'return=minimal' }, body: JSON.stringify({ session: sid, event, story, detail }), keepalive: true }).catch(() => {});
}
