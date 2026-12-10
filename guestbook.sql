-- Supabase > SQL Editor 에 통째로 붙여넣고 Run 하세요.

create table public.guestbook (
  number     bigint generated always as identity primary key,   -- 영수증 번호
  name       text    not null default '익명' check (char_length(name) between 1 and 30),
  anonymous  boolean not null default false,
  message    text    not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

alter table public.guestbook enable row level security;

-- 누구나 읽기 / 쓰기(추가)만 가능. 수정·삭제는 불가 (삭제는 대시보드에서 직접).
create policy "guestbook_read"  on public.guestbook for select to anon using (true);
create policy "guestbook_write" on public.guestbook for insert to anon with check (true);

grant select, insert on public.guestbook to anon;
