-- 001_create_tables.sql
-- Membuat 7 tabel Wardrobee sesuai Kamus Data SRS (Appendix B.6)

-- User
create table public.profiles (
    id uuid primary key references auth.users (id) on delete cascade,
    nama text not null,
    email text not null unique,
    role text not null default 'user' check (role in ('user', 'admin')),
    created_at timestamptz not null default now()
);

-- Kategori
create table public.categories (
    id bigint generated always as identity primary key,
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    nama text not null,
    created_at timestamptz not null default now(),
    unique (user_id, nama)
);

-- Pakaian
-- category_id tanpa "on delete cascade": kategori yang masih dipakai pakaian tidak bisa dihapus
create table public.clothes (
    id bigint generated always as identity primary key,
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    category_id bigint not null references public.categories (id),
    nama text not null,
    warna text not null,
    ukuran text not null,
    created_at timestamptz not null default now()
);

-- Outfit
create table public.outfits (
    id bigint generated always as identity primary key,
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    nama text not null,
    tema text not null check (tema in ('Campus', 'Hangout', 'Formal', 'Wedding', 'Casual')),
    catatan text,
    created_at timestamptz not null default now()
);

-- Penghubung outfit dan pakaian
-- outfit dihapus: barisnya ikut terhapus
-- pakaian yang masih dipakai di outfit tidak bisa dihapus
create table public.outfit_items (
    id bigint generated always as identity primary key,
    outfit_id bigint not null references public.outfits (id) on delete cascade,
    clothes_id bigint not null references public.clothes (id),
    unique (outfit_id, clothes_id)
);

-- Jadwal outfit
-- outfit yang masih dipakai di jadwal tidak bisa dihapus
create table public.schedules (
    id bigint generated always as identity primary key,
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    outfit_id bigint not null references public.outfits (id),
    tanggal date not null,
    acara text not null,
    catatan text,
    created_at timestamptz not null default now()
);

-- Wishlist
create table public.wishlists (
    id bigint generated always as identity primary key,
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    nama text not null,
    harga numeric not null check (harga >= 0),
    status text not null default 'Wanted' check (status in ('Wanted', 'Bought')),
    created_at timestamptz not null default now()
);