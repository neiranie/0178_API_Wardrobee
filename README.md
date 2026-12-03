# 0178_API_Wardrobee

Backend untuk aplikasi Wardrobee. Backend ini memakai Supabase, yang sudah menyediakan database, login, dan REST API.

Repository Mobile: https://github.com/neiranie/0178_Wardrobee

## Isi Repository

| Folder / File | Isi |
|---|---|
| `supabase/migrations/` | File SQL untuk membuat tabel, aturan akses data, dan pembuatan profil otomatis |
| `README.md` | Penjelasan repository ini |
| `.gitignore` | Daftar file yang tidak ikut di-upload ke GitHub, seperti file berisi kunci rahasia |

## Cara Menyiapkan Backend

1. Buat project baru di supabase.com.
2. Buka **Authentication > Sign In / Providers**, lalu matikan **Confirm email**. Dengan begitu, akun baru bisa langsung login tanpa cek email.
3. Buka menu **SQL Editor**, lalu jalankan file di folder `supabase/migrations/` sesuai urutan nomornya:
   - `001_create_tables.sql`: membuat 7 tabel
   - `002_row_level_security.sql`: mengatur supaya pengguna hanya bisa membuka datanya sendiri
   - `003_create_profile_trigger.sql`: membuat profil otomatis setiap ada akun baru

## Daftar Tabel

| Tabel | Isi |
|---|---|
| `profiles` | Data pengguna (nama, email, role) |
| `categories` | Kategori pakaian |
| `clothes` | Pakaian milik pengguna |
| `outfits` | Gabungan beberapa pakaian |
| `outfit_items` | Penghubung outfit dan pakaian |
| `schedules` | Jadwal outfit per tanggal |
| `wishlists` | Pakaian yang ingin dibeli |

## Progress Mingguan

Daftar pekerjaan setiap minggu. Kode di dalam kurung adalah kode commit di GitHub.

### Minggu 4 (2–8 Desember 2026)
- Membuat project Supabase dan mematikan konfirmasi email saat daftar akun.
- **Membuat repository**: menambahkan README, `.gitignore`, dan folder untuk file SQL.