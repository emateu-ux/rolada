-- Rolada · rànquing de família
-- Enganxa tot aquest text a Supabase > SQL Editor > New query > Run.
-- Les taules no són accessibles directament: el joc només hi parla a través
-- de les funcions de sota, i cada funció demana el codi de família.

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.rolada_players (
  id uuid primary key default gen_random_uuid(),
  family_hash text not null,
  name text not null check (char_length(name) between 1 and 20),
  sail text not null default '' check (char_length(sail) <= 12),
  xp integer not null default 0 check (xp >= 0),
  wins integer not null default 0 check (wins >= 0),
  races integer not null default 0 check (races >= 0),
  stars jsonb not null default '{}'::jsonb,
  streak jsonb not null default '{}'::jsonb,
  skin text not null default 'opti' check (char_length(skin) <= 20),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists rolada_players_family_idx on public.rolada_players (family_hash);
-- v2.1: monedes i articles del garatge
alter table public.rolada_players add column if not exists coins integer not null default 0 check (coins >= 0);
alter table public.rolada_players add column if not exists items jsonb not null default '{}'::jsonb;

create table if not exists public.rolada_results (
  id bigint generated always as identity primary key,
  family_hash text not null,
  player_id uuid not null references public.rolada_players (id) on delete cascade,
  kind text not null check (kind in ('level', 'daily')),
  level text not null check (char_length(level) <= 20),
  day integer,
  pos integer not null check (pos between 1 and 50),
  fleet integer not null check (fleet between 1 and 50),
  time_s real,
  created_at timestamptz not null default now()
);
create index if not exists rolada_results_family_day_idx on public.rolada_results (family_hash, day);

alter table public.rolada_players enable row level security;
alter table public.rolada_results enable row level security;
revoke all on public.rolada_players from anon, authenticated;
revoke all on public.rolada_results from anon, authenticated;

create or replace function public.rolada_fh(p_family text)
returns text language sql immutable set search_path = public, extensions as $$
  select encode(extensions.digest(upper(trim(p_family)), 'sha256'), 'hex')
$$;

create or replace function public.rolada_check(p_family text)
returns text language plpgsql immutable set search_path = public, extensions as $$
begin
  if p_family is null or char_length(trim(p_family)) < 6 then
    raise exception 'codi de família massa curt';
  end if;
  return public.rolada_fh(p_family);
end $$;

drop function if exists public.rolada_players_list(text);
create or replace function public.rolada_players_list(p_family text)
returns table (id uuid, name text, sail text, xp integer, wins integer, races integer, stars jsonb, streak jsonb, skin text, coins integer, items jsonb)
language sql security definer set search_path = public, extensions as $$
  select p.id, p.name, p.sail, p.xp, p.wins, p.races, p.stars, p.streak, p.skin, p.coins, p.items
  from public.rolada_players p
  where p.family_hash = public.rolada_check(p_family)
  order by p.created_at
$$;

drop function if exists public.rolada_join(text, text, text);
create or replace function public.rolada_join(p_family text, p_name text, p_sail text)
returns table (id uuid, name text, sail text, xp integer, wins integer, races integer, stars jsonb, streak jsonb, skin text, coins integer, items jsonb)
language plpgsql security definer set search_path = public, extensions as $$
declare fh text := public.rolada_check(p_family);
begin
  if not exists (select 1 from public.rolada_players p where p.family_hash = fh and lower(p.name) = lower(trim(p_name))) then
    if (select count(*) from public.rolada_players p where p.family_hash = fh) >= 12 then
      raise exception 'aquesta família ja té 12 regatistes';
    end if;
    insert into public.rolada_players (family_hash, name, sail)
    values (fh, trim(p_name), upper(trim(coalesce(p_sail, ''))));
  end if;
  return query
    select p.id, p.name, p.sail, p.xp, p.wins, p.races, p.stars, p.streak, p.skin, p.coins, p.items
    from public.rolada_players p
    where p.family_hash = fh and lower(p.name) = lower(trim(p_name))
    limit 1;
end $$;

create or replace function public.rolada_save(p_family text, p_id uuid, p_xp integer, p_wins integer, p_races integer, p_stars jsonb, p_streak jsonb, p_skin text)
returns void language sql security definer set search_path = public, extensions as $$
  update public.rolada_players p set
    xp = greatest(p.xp, least(p_xp, 10000000)),
    wins = greatest(p.wins, least(p_wins, 100000)),
    races = greatest(p.races, least(p_races, 100000)),
    stars = coalesce(p_stars, p.stars),
    streak = coalesce(p_streak, p.streak),
    skin = left(coalesce(p_skin, p.skin), 20),
    updated_at = now()
  where p.id = p_id and p.family_hash = public.rolada_check(p_family)
$$;

-- v2.1: desa també monedes i articles (la versió de 8 paràmetres es manté per a les apps antigues)
create or replace function public.rolada_save(p_family text, p_id uuid, p_xp integer, p_wins integer, p_races integer, p_stars jsonb, p_streak jsonb, p_skin text, p_coins integer, p_items jsonb)
returns void language sql security definer set search_path = public, extensions as $$
  update public.rolada_players p set
    xp = greatest(p.xp, least(p_xp, 10000000)),
    wins = greatest(p.wins, least(p_wins, 100000)),
    races = greatest(p.races, least(p_races, 100000)),
    stars = coalesce(p_stars, p.stars),
    streak = coalesce(p_streak, p.streak),
    skin = left(coalesce(p_skin, p.skin), 20),
    coins = greatest(0, least(coalesce(p_coins, p.coins), 10000000)),
    items = coalesce(p_items, p.items),
    updated_at = now()
  where p.id = p_id and p.family_hash = public.rolada_check(p_family)
$$;

create or replace function public.rolada_result(p_family text, p_id uuid, p_kind text, p_level text, p_day integer, p_pos integer, p_fleet integer, p_time real)
returns void language sql security definer set search_path = public, extensions as $$
  insert into public.rolada_results (family_hash, player_id, kind, level, day, pos, fleet, time_s)
  select p.family_hash, p.id, p_kind, p_level, p_day, p_pos, p_fleet, p_time
  from public.rolada_players p
  where p.id = p_id and p.family_hash = public.rolada_check(p_family)
$$;

create or replace function public.rolada_board(p_family text, p_day integer)
returns table (id uuid, name text, sail text, xp integer, wins integer, races integer, stars jsonb, skin text, daily_pos integer, daily_time real)
language sql security definer set search_path = public, extensions as $$
  select p.id, p.name, p.sail, p.xp, p.wins, p.races, p.stars, p.skin, d.pos, d.time_s
  from public.rolada_players p
  left join lateral (
    select r.pos, r.time_s from public.rolada_results r
    where r.player_id = p.id and r.kind = 'daily' and r.day = p_day
    order by r.pos, r.time_s limit 1
  ) d on true
  where p.family_hash = public.rolada_check(p_family)
$$;

-- v2.1: rànquing per prova (millor posició de cada regatista en un nivell)
create or replace function public.rolada_level_board(p_family text, p_level text)
returns table (id uuid, name text, sail text, best_pos integer, best_fleet integer, best_time real, races integer, wins integer)
language sql security definer set search_path = public, extensions as $$
  select p.id, p.name, p.sail, b.pos, b.fleet, b.time_s,
    (select count(*)::int from public.rolada_results r where r.player_id = p.id and r.kind = 'level' and r.level = p_level),
    (select count(*)::int from public.rolada_results r where r.player_id = p.id and r.kind = 'level' and r.level = p_level and r.pos = 1)
  from public.rolada_players p
  left join lateral (
    select r.pos, r.fleet, r.time_s from public.rolada_results r
    where r.player_id = p.id and r.kind = 'level' and r.level = p_level
    order by r.pos, r.time_s limit 1
  ) b on true
  where p.family_hash = public.rolada_check(p_family)
$$;

-- v4: reptes entre germans (mateix vent, amb el vaixell de l'altre com a fantasma)
create table if not exists public.rolada_challenges (
  id bigint generated always as identity primary key,
  family_hash text not null,
  player_id uuid not null references public.rolada_players (id) on delete cascade,
  level text not null check (char_length(level) <= 24),
  seed bigint not null,
  time_s real not null check (time_s > 0),
  track jsonb not null,
  splits jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists rolada_challenges_family_idx on public.rolada_challenges (family_hash, created_at desc);
create table if not exists public.rolada_challenge_tries (
  id bigint generated always as identity primary key,
  family_hash text not null,
  challenge_id bigint not null references public.rolada_challenges (id) on delete cascade,
  player_id uuid not null references public.rolada_players (id) on delete cascade,
  time_s real not null check (time_s > 0),
  created_at timestamptz not null default now()
);
alter table public.rolada_challenges enable row level security;
alter table public.rolada_challenge_tries enable row level security;
revoke all on public.rolada_challenges from anon, authenticated;
revoke all on public.rolada_challenge_tries from anon, authenticated;

create or replace function public.rolada_challenge_create(p_family text, p_id uuid, p_level text, p_seed bigint, p_time real, p_track jsonb, p_splits jsonb)
returns bigint language plpgsql security definer set search_path = public, extensions as $$
declare fh text := public.rolada_check(p_family); nid bigint;
begin
  if pg_column_size(p_track) > 200000 then raise exception 'recorregut massa llarg'; end if;
  if not exists (select 1 from public.rolada_players p where p.id = p_id and p.family_hash = fh) then raise exception 'regatista desconegut'; end if;
  insert into public.rolada_challenges (family_hash, player_id, level, seed, time_s, track, splits)
  values (fh, p_id, left(p_level, 24), p_seed, p_time, p_track, coalesce(p_splits, '[]'::jsonb)) returning id into nid;
  -- keep the last 60 per family
  delete from public.rolada_challenges c where c.family_hash = fh and c.id not in (select c2.id from public.rolada_challenges c2 where c2.family_hash = fh order by c2.created_at desc limit 60);
  return nid;
end $$;

create or replace function public.rolada_challenges(p_family text)
returns table (id bigint, player_id uuid, name text, level text, seed bigint, time_s real, created_at timestamptz, tries jsonb)
language sql security definer set search_path = public, extensions as $$
  select c.id, c.player_id, p.name, c.level, c.seed, c.time_s, c.created_at,
    coalesce((select jsonb_agg(jsonb_build_object('player_id', t.player_id, 'name', tp.name, 'best', t.best))
      from (select t.player_id, min(t.time_s) as best from public.rolada_challenge_tries t where t.challenge_id = c.id group by t.player_id) t
      join public.rolada_players tp on tp.id = t.player_id), '[]'::jsonb)
  from public.rolada_challenges c join public.rolada_players p on p.id = c.player_id
  where c.family_hash = public.rolada_check(p_family)
  order by c.created_at desc limit 30
$$;

create or replace function public.rolada_challenge_get(p_family text, p_cid bigint)
returns table (track jsonb, splits jsonb)
language sql security definer set search_path = public, extensions as $$
  select c.track, c.splits from public.rolada_challenges c
  where c.id = p_cid and c.family_hash = public.rolada_check(p_family)
$$;

create or replace function public.rolada_challenge_try(p_family text, p_cid bigint, p_id uuid, p_time real)
returns void language sql security definer set search_path = public, extensions as $$
  insert into public.rolada_challenge_tries (family_hash, challenge_id, player_id, time_s)
  select c.family_hash, c.id, p.id, p_time
  from public.rolada_challenges c join public.rolada_players p on p.id = p_id and p.family_hash = c.family_hash
  where c.id = p_cid and c.family_hash = public.rolada_check(p_family)
$$;

revoke execute on all functions in schema public from public;
grant execute on function public.rolada_players_list(text) to anon, authenticated;
grant execute on function public.rolada_join(text, text, text) to anon, authenticated;
grant execute on function public.rolada_save(text, uuid, integer, integer, integer, jsonb, jsonb, text) to anon, authenticated;
grant execute on function public.rolada_save(text, uuid, integer, integer, integer, jsonb, jsonb, text, integer, jsonb) to anon, authenticated;
grant execute on function public.rolada_level_board(text, text) to anon, authenticated;
grant execute on function public.rolada_result(text, uuid, text, text, integer, integer, integer, real) to anon, authenticated;
grant execute on function public.rolada_board(text, integer) to anon, authenticated;
grant execute on function public.rolada_challenge_create(text, uuid, text, bigint, real, jsonb, jsonb) to anon, authenticated;
grant execute on function public.rolada_challenges(text) to anon, authenticated;
grant execute on function public.rolada_challenge_get(text, bigint) to anon, authenticated;
grant execute on function public.rolada_challenge_try(text, bigint, uuid, real) to anon, authenticated;

-- Keepalive: the free plan pauses a project after 7 days without activity.
-- A read through rolada_players_list was not enough (paused on 10/12/2026), so the weekly
-- workflow calls this function, which writes one row (always the same one) to the database.
create table if not exists public.rolada_keepalive (
  id integer primary key default 1 check (id = 1),
  last_ping timestamptz not null default now(),
  n bigint not null default 0
);
alter table public.rolada_keepalive enable row level security;
revoke all on public.rolada_keepalive from anon, authenticated;

create or replace function public.rolada_ping()
returns timestamptz
language sql security definer set search_path = public as $$
  insert into public.rolada_keepalive as k (id, last_ping, n) values (1, now(), 1)
  on conflict (id) do update set last_ping = now(), n = k.n + 1
  returning k.last_ping
$$;
revoke execute on function public.rolada_ping() from public;
grant execute on function public.rolada_ping() to anon, authenticated;
