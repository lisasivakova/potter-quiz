-- Potter Quiz: database setup. Run once in Supabase → SQL Editor → New query → Run.

-- 1. The table the app saves to: quiz answers and the wardrobe.
create table if not exists public.rounds (
  game       text        not null,
  id         text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (game, id)
);

-- 2. Keep updated_at fresh on every save.
create or replace function public.rounds_touch()
returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end;
$$;
drop trigger if exists rounds_touch on public.rounds;
create trigger rounds_touch before update on public.rounds
  for each row execute function public.rounds_touch();

-- 3. Access: the app's public key can read, add and update rows, but never delete them.
alter table public.rounds enable row level security;
drop policy if exists "read"   on public.rounds;
drop policy if exists "add"    on public.rounds;
drop policy if exists "update" on public.rounds;
create policy "read"   on public.rounds for select to anon using (true);
create policy "add"    on public.rounds for insert to anon with check (true);
create policy "update" on public.rounds for update to anon using (true) with check (true);
grant select, insert, update on public.rounds to anon;
