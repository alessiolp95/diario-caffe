-- Diario caffè: archivio su Supabase.
-- Incolla tutto in Supabase → SQL Editor → New query, poi premi "Run".

-- Caffè e estrazioni: ogni riga appartiene al tuo account.
create table if not exists public.coffees (
  id text primary key,
  owner uuid not null default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.brews (
  id text primary key,
  owner uuid not null default auth.uid() references auth.users on delete cascade,
  coffee_id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create index if not exists brews_coffee_idx on public.brews (coffee_id);

-- Sicurezza: ognuno vede e modifica solo i propri dati.
alter table public.coffees enable row level security;
alter table public.brews enable row level security;

drop policy if exists "coffees: solo il proprietario" on public.coffees;
create policy "coffees: solo il proprietario" on public.coffees
  for all to authenticated
  using (owner = auth.uid()) with check (owner = auth.uid());

drop policy if exists "brews: solo il proprietario" on public.brews;
create policy "brews: solo il proprietario" on public.brews
  for all to authenticated
  using (owner = auth.uid()) with check (owner = auth.uid());

-- Aggiornamenti in tempo reale tra iPhone e Mac.
alter publication supabase_realtime add table public.coffees, public.brews;

-- Foto delle confezioni: cartella "photos", leggibile tramite link,
-- caricabile e cancellabile solo dal tuo account (ognuno nella propria sottocartella).
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do update set public = true;

drop policy if exists "photos: lettura propria" on storage.objects;
create policy "photos: lettura propria" on storage.objects
  for select to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "photos: caricamento" on storage.objects;
create policy "photos: caricamento" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "photos: eliminazione" on storage.objects;
create policy "photos: eliminazione" on storage.objects
  for delete to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
