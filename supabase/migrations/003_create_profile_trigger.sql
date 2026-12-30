-- 003_create_profile_trigger.sql
-- Membuat baris profiles otomatis setiap ada akun baru (role awal: user)
-- Jalankan setelah 002_row_level_security.sql

-- =========================================================
-- Fungsi yang dijalankan setiap kali ada akun baru
-- =========================================================
-- security definer: fungsi berjalan dengan hak pembuatnya, supaya bisa menulis ke tabel profiles
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
    -- Simpan id, nama, dan email akun baru ke tabel profiles
    -- Role tidak diisi, jadi otomatis 'user' (nilai default di tabel)
    insert into public.profiles (id, nama, email)
    values (
        -- id akun dari auth.users
        new.id,
        -- nama dari data tambahan saat daftar ("data": { "nama": ... }), jika kosong diisi ''
        coalesce(new.raw_user_meta_data ->> 'nama', ''),
        -- email akun
        new.email
    );
    return new;
end;
$$;

-- =========================================================
-- Trigger: jalankan fungsi di atas setelah akun baru dibuat di auth.users
-- =========================================================
create trigger on_auth_user_created
after insert on auth.users
for each row
execute function public.handle_new_user();