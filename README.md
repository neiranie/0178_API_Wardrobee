# 0178_API_Wardrobee

Bagian backend (server) untuk aplikasi Wardrobee. Backend ini memakai **Supabase**. Supabase sudah menyediakan database, fitur login, dan REST API, jadi tidak perlu membuat server sendiri.

Repository aplikasi Android: https://github.com/neiranie/0178_Wardrobee

## Isi Repository

| Folder / File | Isi |
|---|---|
| `postman/` | File Postman untuk menguji API |
| `supabase/migrations/` | File SQL untuk membuat tabel dan aturan akses data |
| `supabase/scripts/` | File SQL untuk menjadikan sebuah akun sebagai Admin |
| `.env.example` | Contoh pengaturan, tanpa kunci asli |
| `.gitignore` | Daftar file yang tidak boleh di-upload ke GitHub |
| `README.md` | Penjelasan repository ini |

## Cara Menyiapkan Backend

1. Buat project baru di supabase.com.
2. Buka **Authentication > Sign In / Providers**, lalu matikan **Confirm email**. Dengan begitu, akun baru bisa langsung login tanpa konfirmasi email.
3. Buka **SQL Editor**, lalu jalankan file di folder `supabase/migrations/` secara berurutan:
   - `001_create_tables.sql`: membuat 7 tabel.
   - `002_row_level_security.sql`: mengatur agar setiap pengguna hanya bisa membuka datanya sendiri.
   - `003_create_profile_trigger.sql`: membuat profil secara otomatis setiap ada akun baru.
4. Untuk membuat akun Admin:
   - Daftarkan akun lewat aplikasi atau Postman.
   - Buka `supabase/scripts/make_admin.sql`, lalu ganti email contoh dengan email akun tadi.
   - Jalankan file itu di SQL Editor.
5. Untuk menguji API, ikuti bagian **Cara Menguji dengan Postman** di bawah.

## Daftar Tabel

| Tabel | Isi |
|---|---|
| `profiles` | Data pengguna: nama, email, dan role (User atau Admin) |
| `categories` | Kategori pakaian, misalnya Tops dan Bottoms |
| `clothes` | Daftar pakaian |
| `outfits` | Daftar outfit |
| `outfit_items` | Pakaian apa saja yang ada di dalam sebuah outfit |
| `schedules` | Jadwal memakai outfit |
| `wishlists` | Pakaian yang ingin dibeli |

## Daftar Endpoint

Semua permintaan dikirim ke alamat `SUPABASE_URL` dan wajib memakai header `apikey`. Setelah login, tambahkan juga header `Authorization: Bearer access_token`.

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

Arti setiap method:
- **GET**: melihat atau mencari data
- **POST**: menambah data
- **PATCH**: mengubah data
- **DELETE**: menghapus data

Contoh mencari pakaian yang namanya mengandung kata "kaos":

```
GET /rest/v1/clothes?nama=ilike.*kaos*
```

## Cara Menguji dengan Postman

1. Buka Postman, lalu **Import** dua file dari folder `postman/`:
   - `Wardrobee.postman_collection.json` (daftar pengujian)
   - `Wardrobee.postman_environment.example.json` (daftar variabel)
2. Pilih environment **Wardrobee**, lalu isi dua variabel ini:
   - `base_url`: alamat project Supabase
   - `api_key`: publishable key Supabase

   Variabel lainnya akan terisi sendiri saat pengujian dijalankan.
3. Jalankan folder secara berurutan:
   **Auth** (Register atau Login) → **Categories** → **Clothes** → **Outfits** → **Schedules** → **Wishlists** → **Delete Rules**.
4. Jalankan folder **Profiles (Admin)** paling akhir:
   - Jadikan akun sebagai Admin dengan `make_admin.sql`.
   - Jalankan **Login** memakai akun Admin tersebut.
   - Jalankan folder **Profiles (Admin)**.

Penjelasan setiap pengujian bisa dilihat di kolom **Description** di Postman. Pengecekan otomatis ada di tab **Tests**.

### Daftar Variabel

| Variabel | Fungsi | Cara terisi |
|---|---|---|
| `base_url` | Alamat project Supabase | Diisi sendiri |
| `api_key` | Publishable key Supabase (jangan di-upload ke GitHub) | Diisi sendiri |
| `access_token` | Tanda bahwa pengguna sudah login | Otomatis setelah Register atau Login |
| `refresh_token` | Dipakai untuk meminta `access_token` baru | Otomatis setelah Register atau Login |
| `user_id` | Id akun yang sedang login | Otomatis setelah Register atau Login |
| `target_user_id` | Id pengguna lain yang role-nya akan diubah Admin | Otomatis dari Get All Profiles |
| `category_id`, `clothes_id`, `outfit_id`, `schedule_id`, `wishlist_id` | Id data yang baru dibuat, dipakai saat mengubah dan menghapus | Otomatis setelah data ditambah |

## Progress Mingguan

Minggu dihitung dari Kamis ke Kamis. Kode di dalam kurung adalah kode commit di GitHub.

### Minggu 4 (27 November – 3 Desember 2026)
Dibuat tanggal 3 Desember 2026
- **Membuat project Supabase**: memilih server Singapore dan mematikan konfirmasi email.
- **Membuat repository** (`4043dc7`): menambahkan README, `.gitignore`, dan folder SQL.
- **Membuat tabel** (`ace80e5`): membuat 7 tabel sesuai rancangan di SRS.
- **Aturan akses data** (`e234a5e`): setiap pengguna hanya bisa membuka datanya sendiri, dan hanya Admin yang bisa mengubah role.
- **Profil otomatis** (`1f9a017`): setiap akun baru langsung mendapat role User.
- **Memperbarui README** (`364ef1a`): menambahkan cara menyiapkan backend dan daftar tabel.

### Minggu 5 (4–10 Desember 2026)
Dibuat tanggal 6 Desember 2026
- **Contoh pengaturan** (`763886e`): menambahkan file `.env.example`.
- **File Admin** (`94ebaec`): menambahkan file SQL untuk menjadikan akun sebagai Admin.
- **Daftar endpoint** (`51c0b3b`): menambahkan daftar alamat API di README.

### Minggu 6 (11–17 Desember 2026)
Dibuat tanggal 16 Desember 2026
- **Template Postman** (`9cbeec6`): menambahkan contoh environment Postman tanpa kunci asli.
- **Uji login** (`612adb6`): menguji daftar akun, login, minta token baru, lihat profil, dan logout di Postman.
- **Memperbarui README** (`f2f2232`): menambahkan penjelasan folder Postman dan progres Minggu 6.

### Minggu 7 (18–24 Desember 2026)
Dibuat tanggal 24 Desember 2026
- **Rencana uji Kategori** (`ac872d6`): mencatat rencana pengujian tambah, lihat, ubah, dan hapus kategori di README. Pengujiannya baru dimasukkan ke file Postman pada Minggu 8.

### Minggu 8 (25–30 Desember 2026)
Dibuat tanggal 30 Desember 2026
- **Variabel Postman** (`6b0b2b2`): menambahkan tempat penyimpanan id data (kategori, pakaian, outfit, jadwal, wishlist, dan pengguna) di environment Postman. File ini tetap tidak berisi kunci asli.
- **Uji Kategori, Pakaian, dan Outfit** (`29bcd3c`): menambahkan pengujian tambah, lihat, ubah, dan hapus untuk Kategori, Pakaian, dan Outfit. Ditambahkan juga uji aturan hapus, misalnya kategori yang masih dipakai pakaian tidak bisa dihapus.
- **Uji Jadwal, Wishlist, dan Manage Users**: menambahkan pengujian tambah, lihat, ubah, dan hapus untuk Jadwal dan Wishlist, serta uji Admin mengubah role pengguna lain.
- **Memperbarui README**: menambahkan cara menguji dengan Postman, daftar variabel, dan progres Minggu 8.