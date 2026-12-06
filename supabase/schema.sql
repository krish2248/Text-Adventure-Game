-- Anonymous choice counters for "X% of players chose this".
create table if not exists public.choice_counts (
  point text not null,
  choice int not null,
  n bigint not null default 0,
  primary key (point, choice)
);
alter table public.choice_counts enable row level security;

create or replace function public.record_choice(p_point text, p_choice int)
returns table(choice int, n bigint)
language plpgsql security definer set search_path = public as $$
begin
  if length(p_point) > 200 or p_choice < 0 or p_choice > 20 then return; end if;
  insert into choice_counts(point, choice, n) values (p_point, p_choice, 1)
    on conflict (point, choice) do update set n = choice_counts.n + 1;
  return query select c.choice, c.n from choice_counts c where c.point = p_point;
end $$;
grant execute on function public.record_choice(text, int) to anon;

-- Funnel events: story_start, chapter, ending. No user ids.
create table if not exists public.story_events (
  id bigint generated always as identity primary key,
  at timestamptz not null default now(),
  session uuid not null,
  event text not null check (event in ('story_start','chapter','ending')),
  story text not null check (length(story) < 60),
  detail text check (length(detail) < 80)
);
alter table public.story_events enable row level security;
create policy "insert events" on public.story_events for insert to anon with check (true);
