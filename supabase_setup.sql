-- Jalankan di Supabase: SQL Editor > New query > Run
-- Membuat tabel skor untuk papan skor online game "Awas PR!"

create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 12),
  score int not null check (score between 0 and 100000),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

-- Semua orang boleh melihat papan skor
create policy "baca skor" on public.scores
  for select to anon using (true);

-- Semua orang boleh mengirim skor (batas nama dan skor dijaga oleh check di atas)
create policy "kirim skor" on public.scores
  for insert to anon with check (true);

grant select, insert on public.scores to anon;
