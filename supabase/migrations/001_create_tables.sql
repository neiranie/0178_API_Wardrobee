-- 001_create_tables.sql
-- Membuat 7 tabel Wardrobee sesuai Kamus Data SRS (Appendix B.6)
-- Jalankan file ini pertama kali di menu SQL Editor Supabase

-- =========================================================
-- Tabel profiles: data pengguna (User dan Admin)
-- =========================================================
create table public.profiles (
    -- id sama dengan id akun di auth.users, jika akun dihapus profil ikut terhapus
    id uuid primary key references auth.users (id) on delete cascade,
    -- nama lengkap pengguna, wajib diisi
    nama text not null,
    -- email pengguna, tidak boleh sama dengan pengguna lain
    email text not null unique,
    -- role hanya boleh 'user' atau 'admin', akun baru otomatis 'user'
    role text not null default 'user' check (role in ('user', 'admin')),
    -- waktu profil dibuat, terisi otomatis
    created_at timestamptz not null default now()
);

-- =========================================================
-- Tabel categories: kategori pakaian (misalnya Tops, Bottoms)
-- =========================================================
create table public.categories (
    -- id dibuat otomatis oleh database (1, 2, 3, ...)
    id bigint generated always as identity primary key,
    -- pemilik kategori, otomatis diisi id pengguna yang sedang login
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    -- nama kategori, wajib diisi
    nama text not null,
    -- waktu data dibuat, terisi otomatis
    created_at timestamptz not null default now(),
    -- satu pengguna tidak boleh punya dua kategori dengan nama yang sama
    unique (user_id, nama)
);

-- =========================================================
-- Tabel clothes: pakaian di lemari digital
-- =========================================================
-- category_id tanpa "on delete cascade": kategori yang masih dipakai pakaian tidak bisa dihapus
create table public.clothes (
    -- id dibuat otomatis oleh database
    id bigint generated always as identity primary key,
    -- pemilik pakaian, otomatis diisi id pengguna yang sedang login
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    -- kategori pakaian, wajib diisi dan harus ada di tabel categories
    category_id bigint not null references public.categories (id),
    -- nama pakaian, misalnya "Kaos Putih"
    nama text not null,
    -- warna pakaian
    warna text not null,
    -- ukuran pakaian, misalnya S, M, L
    ukuran text not null,
    -- waktu data dibuat, terisi otomatis
    created_at timestamptz not null default now()
);

-- =========================================================
-- Tabel outfits: gabungan beberapa pakaian menjadi satu outfit
-- =========================================================
create table public.outfits (
    -- id dibuat otomatis oleh database
    id bigint generated always as identity primary key,
    -- pemilik outfit, otomatis diisi id pengguna yang sedang login
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    -- nama outfit, misalnya "Campus Look"
    nama text not null,
    -- tema outfit hanya boleh salah satu dari 5 pilihan ini
    tema text not null check (tema in ('Campus', 'Hangout', 'Formal', 'Wedding', 'Casual')),
    -- catatan tambahan, boleh kosong
    catatan text,
    -- waktu data dibuat, terisi otomatis
    created_at timestamptz not null default now()
);

-- =========================================================
-- Tabel outfit_items: penghubung outfit dan pakaian
-- =========================================================
-- outfit dihapus: barisnya ikut terhapus
-- pakaian yang masih dipakai di outfit tidak bisa dihapus
create table public.outfit_items (
    -- id dibuat otomatis oleh database
    id bigint generated always as identity primary key,
    -- outfit yang memakai pakaian ini, ikut terhapus jika outfit dihapus
    outfit_id bigint not null references public.outfits (id) on delete cascade,
    -- pakaian yang dimasukkan ke outfit
    clothes_id bigint not null references public.clothes (id),
    -- pakaian yang sama tidak boleh dimasukkan dua kali ke outfit yang sama
    unique (outfit_id, clothes_id)
);

-- =========================================================
-- Tabel schedules: jadwal memakai outfit pada tanggal tertentu
-- =========================================================
-- outfit yang masih dipakai di jadwal tidak bisa dihapus
create table public.schedules (
    -- id dibuat otomatis oleh database
    id bigint generated always as identity primary key,
    -- pemilik jadwal, otomatis diisi id pengguna yang sedang login
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    -- outfit yang akan dipakai, wajib diisi
    outfit_id bigint not null references public.outfits (id),
    -- tanggal memakai outfit
    tanggal date not null,
    -- nama acara, misalnya "Kuliah"
    acara text not null,
    -- catatan tambahan, boleh kosong
    catatan text,
    -- waktu data dibuat, terisi otomatis
    created_at timestamptz not null default now()
);

-- =========================================================
-- Tabel wishlists: pakaian yang ingin dibeli
-- =========================================================
create table public.wishlists (
    -- id dibuat otomatis oleh database
    id bigint generated always as identity primary key,
    -- pemilik wishlist, otomatis diisi id pengguna yang sedang login
    user_id uuid not null default auth.uid() references public.profiles (id) on delete cascade,
    -- nama barang yang ingin dibeli
    nama text not null,
    -- perkiraan harga, tidak boleh negatif
    harga numeric not null check (harga >= 0),
    -- status hanya 'Wanted' (masih ingin) atau 'Bought' (sudah dibeli), awalnya 'Wanted'
    status text not null default 'Wanted' check (status in ('Wanted', 'Bought')),
    -- waktu data dibuat, terisi otomatis
    created_at timestamptz not null default now()
);