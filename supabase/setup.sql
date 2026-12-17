-- 우리 사진 지도: Supabase SQL Editor에 통째로 붙여 넣고 Run 한 번.
-- 사진 정보(photos), 댓글(comments), 사진 파일 보관함(storage 'photos')을 만든다.

-- 1. 사진 정보
create table if not exists public.photos (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name  text not null check (char_length(name) between 1 and 30),      -- 올린 사람
  title text check (char_length(title) <= 80),                         -- 제목 (선택)
  note  text check (char_length(note) <= 300),                         -- 메모 (선택)
  path  text not null,                                                 -- 원본 파일 경로
  thumb text not null,                                                 -- 지도용 작은 이미지 경로
  w int, h int,                                                        -- 원본 크기
  color text,                                                          -- 대표 색 (#rrggbb)
  x real not null default 0, y real not null default 0                 -- 지도 위 자리 (사이트가 계산)
);

-- 2. 댓글
create table if not exists public.comments (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  photo_id uuid not null references public.photos(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 30),
  body text not null check (char_length(body) between 1 and 500)
);
create index if not exists comments_photo_idx on public.comments(photo_id);

-- 3. 누구나 보고, 올리고, 댓글 달 수 있게. 고치기·지우기는 대시보드에서 나림만.
alter table public.photos   enable row level security;
alter table public.comments enable row level security;

drop policy if exists "photos read"    on public.photos;
drop policy if exists "photos insert"  on public.photos;
drop policy if exists "comments read"  on public.comments;
drop policy if exists "comments insert" on public.comments;
create policy "photos read"     on public.photos   for select to anon, authenticated using (true);
create policy "photos insert"   on public.photos   for insert to anon, authenticated with check (true);
create policy "comments read"   on public.comments for select to anon, authenticated using (true);
create policy "comments insert" on public.comments for insert to anon, authenticated with check (true);

-- 4. 사진·영상 파일 보관함 (공개 읽기, 한 개 50MB까지, 이미지와 영상)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('photos', 'photos', true, 52428800,
        array['image/jpeg','image/png','image/webp','image/gif','image/heic','image/heif','video/mp4','video/quicktime','video/webm','video/x-m4v'])
on conflict (id) do update set public = true,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "photos bucket upload" on storage.objects;
create policy "photos bucket upload" on storage.objects
  for insert to anon, authenticated with check (bucket_id = 'photos');
