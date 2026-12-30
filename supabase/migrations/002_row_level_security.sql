-- 002_row_level_security.sql
-- Aturan akses data sesuai SRS 5.3 dan REQ-USR
-- Jalankan setelah 001_create_tables.sql

-- =========================================================
-- Aktifkan RLS (Row Level Security) di semua tabel
-- Dengan RLS, setiap baris data hanya bisa diakses sesuai aturan (policy) di bawah
-- =========================================================
alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.clothes enable row level security;
alter table public.outfits enable row level security;
alter table public.outfit_items enable row level security;
alter table public.schedules enable row level security;
alter table public.wishlists enable row level security;

-- =========================================================
-- Izin dasar
-- =========================================================
-- Izin dasar untuk pengguna yang sudah login (bukan untuk pengunjung tanpa login)
grant select, insert, update, delete on all tables in schema public to authenticated;
-- Izin memakai penomoran id otomatis
grant usage, select on all sequences in schema public to authenticated;

-- Pengguna hanya boleh mengubah kolom role di profiles (itu pun hanya Admin, lihat aturan di bawah)
-- Nama dan email tidak bisa diubah lewat API
revoke update on public.profiles from authenticated;
grant update (role) on public.profiles to authenticated;

-- =========================================================
-- Fungsi bantu
-- =========================================================
-- Fungsi untuk mengecek apakah pengguna yang login adalah Admin
-- security definer: fungsi berjalan dengan hak pembuatnya, supaya bisa membaca tabel profiles
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
    -- hasilnya true jika profil pengguna yang login punya role 'admin'
    select exists (
        select 1 from public.profiles
        where id = auth.uid() and role = 'admin'
    );
$$;

-- =========================================================
-- Aturan tabel profiles
-- =========================================================
-- profiles: lihat profil sendiri, Admin bisa melihat semua (REQ-USR-02)
create policy "profiles_select_own_or_admin"
on public.profiles for select
to authenticated
using (id = auth.uid() or public.is_admin());

-- profiles: hanya Admin yang bisa mengubah role, dan bukan role akunnya sendiri (REQ-USR-03, REQ-USR-04)
create policy "profiles_update_admin_only"
on public.profiles for update
to authenticated
using (public.is_admin() and id <> auth.uid())
with check (public.is_admin() and id <> auth.uid());

-- =========================================================
-- Aturan tabel data milik pengguna
-- using      = baris mana yang boleh dilihat, diubah, atau dihapus
-- with check = data baru atau hasil ubahan harus memenuhi syarat ini
-- =========================================================

-- categories: hanya data milik sendiri
create policy "categories_owner_all"
on public.categories for all
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

-- clothes: hanya data milik sendiri, dan kategorinya juga harus milik sendiri
create policy "clothes_owner_all"
on public.clothes for all
to authenticated
using (user_id = auth.uid())
with check (
    user_id = auth.uid()
    and exists (
        select 1 from public.categories c
        where c.id = category_id and c.user_id = auth.uid()
    )
);

-- outfits: hanya data milik sendiri
create policy "outfits_owner_all"
on public.outfits for all
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());

-- outfit_items: outfit dan pakaiannya harus milik sendiri
create policy "outfit_items_owner_all"
on public.outfit_items for all
to authenticated
using (
    -- boleh dilihat jika outfit-nya milik sendiri
    exists (
        select 1 from public.outfits o
        where o.id = outfit_id and o.user_id = auth.uid()
    )
)
with check (
    -- boleh ditambah jika outfit dan pakaiannya sama-sama milik sendiri
    exists (
        select 1 from public.outfits o
        where o.id = outfit_id and o.user_id = auth.uid()
    )
    and exists (
        select 1 from public.clothes cl
        where cl.id = clothes_id and cl.user_id = auth.uid()
    )
);

-- schedules: hanya data milik sendiri, dan outfitnya juga harus milik sendiri
create policy "schedules_owner_all"
on public.schedules for all
to authenticated
using (user_id = auth.uid())
with check (
    user_id = auth.uid()
    and exists (
        select 1 from public.outfits o
        where o.id = outfit_id and o.user_id = auth.uid()
    )
);

-- wishlists: hanya data milik sendiri
create policy "wishlists_owner_all"
on public.wishlists for all
to authenticated
using (user_id = auth.uid())
with check (user_id = auth.uid());