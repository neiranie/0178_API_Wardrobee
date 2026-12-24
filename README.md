# 0178_API_Wardrobee

Backend untuk aplikasi Wardrobee. Backend memakai Supabase, yang sudah berisi database, fitur login, dan REST API.

Repository Mobile: https://github.com/neiranie/0178_Wardrobee

## Isi Repository

| Folder / File | Isi |
|---|---|
| `postman/` | Koleksi Postman untuk menguji endpoint |
| `supabase/migrations/` | File SQL untuk membuat tabel dan aturan data |
| `supabase/scripts/` | File SQL untuk menjadikan akun sebagai Admin |
| `.env.example` | Contoh pengaturan, tanpa kunci asli |
| `.gitignore` | Daftar file yang tidak di-upload ke GitHub |
| `README.md` | Penjelasan repository ini |

## Cara Menyiapkan Backend

1. Buat project baru di supabase.com.
2. Buka **Authentication > Sign In / Providers**, lalu matikan **Confirm email**, supaya akun baru bisa langsung login.
3. Buka **SQL Editor**, lalu jalankan file di `supabase/migrations/` sesuai urutan:
   - `001_create_tables.sql`: membuat 7 tabel
   - `002_row_level_security.sql`: pengguna hanya bisa membuka datanya sendiri
   - `003_create_profile_trigger.sql`: akun baru otomatis mendapat profil
4. Untuk membuat akun Admin: daftar akun lewat aplikasi atau Postman, ganti email di `supabase/scripts/make_admin.sql`, lalu jalankan file itu.
5. Untuk menguji endpoint: import kedua file di folder `postman/` ke Postman, lalu isi `base_url` dan `api_key` di environment **Wardrobee**. Jalankan **Login** dulu sebelum permintaan lain.

## Daftar Tabel

| Tabel | Isi |
|---|---|
| `profiles` | Data pengguna (nama, email, role) |
| `categories` | Kategori pakaian |
| `clothes` | Pakaian |
| `outfits` | Outfit |
| `outfit_items` | Pakaian di dalam outfit |
| `schedules` | Jadwal outfit |
| `wishlists` | Pakaian yang ingin dibeli |

## Daftar Endpoint

Setiap permintaan memakai alamat `SUPABASE_URL` dan header `apikey`. Setelah login, tambahkan header `Authorization: Bearer access_token`.

| Fungsi | Method | Endpoint |
|---|---|---|
| Daftar akun | POST | `/auth/v1/signup` |
| Login | POST | `/auth/v1/token?grant_type=password` |
| Minta token baru | POST | `/auth/v1/token?grant_type=refresh_token` |
| Logout | POST | `/auth/v1/logout` |
| Kategori | GET, POST, PATCH, DELETE | `/rest/v1/categories` |
| Pakaian | GET, POST, PATCH, DELETE | `/rest/v1/clothes` |
| Outfit | GET, POST, PATCH, DELETE | `/rest/v1/outfits` |
| Pakaian di dalam outfit | GET, POST, DELETE | `/rest/v1/outfit_items` |
| Jadwal | GET, POST, PATCH, DELETE | `/rest/v1/schedules` |
| Wishlist | GET, POST, PATCH, DELETE | `/rest/v1/wishlists` |
| Profil dan Manage Users | GET, PATCH | `/rest/v1/profiles` |

GET untuk melihat dan mencari, POST untuk menambah, PATCH untuk mengubah, DELETE untuk menghapus.

Contoh mencari pakaian bernama "kaos":

```
GET /rest/v1/clothes?nama=ilike.*kaos*
```

## Progress Mingguan

Minggu dihitung dari Kamis ke Kamis. Kode di dalam kurung adalah kode commit di GitHub.

### Minggu 4 (27 November – 3 Desember 2026)
Dibuat tanggal 3 Desember 2026
- **Membuat project Supabase**: memilih region Singapore dan mematikan konfirmasi email.
- **Membuat repository** (`4043dc7`): menambahkan README, `.gitignore`, dan folder SQL.
- **Membuat tabel** (`ace80e5`): membuat 7 tabel sesuai rancangan di SRS.
- **Aturan data** (`e234a5e`): pengguna hanya bisa membuka datanya sendiri, dan hanya Admin yang bisa mengubah role.
- **Profil otomatis** (`1f9a017`): akun baru langsung mendapat role User.
- **Memperbarui README** (`364ef1a`): menambahkan cara menyiapkan backend dan daftar tabel.

### Minggu 5 (4–10 Desember 2026)
Dibuat tanggal 6 Desember 2026
- **Contoh pengaturan** (`763886e`): menambahkan file `.env.example`.
- **File Admin** (`94ebaec`): menambahkan file SQL untuk menjadikan akun sebagai Admin.
- **Daftar endpoint** (`51c0b3b`): menambahkan daftar alamat API.

### Minggu 6 (11–17 Desember 2026)
Dibuat tanggal 16 Desember 2026
- **Template Postman** (`9cbeec6`): menambahkan contoh environment Postman tanpa kunci asli.
- **Uji login** (`612adb6`): menguji daftar akun, login, refresh token, profil, dan logout lewat Postman.
- **Memperbarui README** (`f2f2232`): menambahkan folder Postman dan progres Minggu 6.

### Minggu 7 (18–24 Desember 2026)
Dibuat tanggal 24 Desember 2026
- **Uji CRUD Kategori**: menambahkan pengujian tambah, lihat, ubah, dan hapus kategori di Postman, termasuk cek nama kategori yang tidak boleh sama.