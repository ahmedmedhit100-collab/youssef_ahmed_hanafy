-- نفّذ هذا الملف مرة واحدة من: Supabase > SQL Editor > New query
create table if not exists public.portfolio_settings (
  id smallint primary key default 1 check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.inquiries (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text,
  problem text not null,
  created_at timestamptz not null default now()
);

alter table public.portfolio_settings enable row level security;
alter table public.inquiries enable row level security;

-- لا توجد سياسات عامة: التطبيق يتصل من الخادم بالمفتاح السري فقط.
