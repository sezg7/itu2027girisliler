-- Safely adds per-account cloud storage for the YKS planner.
-- Existing accounts, profiles, and planner data are not deleted or changed.
begin;

create table if not exists public.planner_data (
  owner_id uuid primary key references public.profiles(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.planner_data enable row level security;
revoke all on public.planner_data from public, anon, authenticated;
grant select, insert, update on public.planner_data to authenticated;

drop policy if exists "Kullanıcı kendi planlayıcı verisini görebilir" on public.planner_data;
create policy "Kullanıcı kendi planlayıcı verisini görebilir"
on public.planner_data for select to authenticated
using (owner_id = (select auth.uid()));

drop policy if exists "Kullanıcı kendi planlayıcı verisini ekleyebilir" on public.planner_data;
create policy "Kullanıcı kendi planlayıcı verisini ekleyebilir"
on public.planner_data for insert to authenticated
with check (owner_id = (select auth.uid()));

drop policy if exists "Kullanıcı kendi planlayıcı verisini güncelleyebilir" on public.planner_data;
create policy "Kullanıcı kendi planlayıcı verisini güncelleyebilir"
on public.planner_data for update to authenticated
using (owner_id = (select auth.uid()))
with check (owner_id = (select auth.uid()));

notify pgrst, 'reload schema';
commit;
