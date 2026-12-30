-- make_admin.sql
-- Menjadikan satu akun sebagai Admin (SRS bagian 2.7).
-- Cara pakai:
-- 1. Daftarkan akun lewat aplikasi seperti biasa.
-- 2. Ganti email di bawah dengan email akun tersebut.
-- 3. Jalankan di menu SQL Editor Supabase.
-- Catatan: SQL Editor berjalan sebagai pemilik project, jadi aturan RLS tidak menghalangi perintah ini.

-- Ubah role akun dengan email tertentu menjadi 'admin'
update public.profiles
set role = 'admin'
where email = 'email_admin@contoh.com';