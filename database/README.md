# Folder Database - Suara Fasilkom

Folder ini berisi SQL untuk membuat database MySQL/MariaDB dan mengisi beberapa data demonstrasi.

## Isi folder

- `schema.sql` — membuat database `suara_fasilkom`, seluruh tabel, indeks, foreign key, dan master ruangan awal.
- `seed_data.sql` — memasukkan beberapa laporan, riwayat, program progres, dan jadwal contoh.
- `install.sql` — gabungan schema dan data contoh untuk instalasi baru.
- `README.md` — panduan ini.

## Import melalui phpMyAdmin (XAMPP)

1. Jalankan MySQL dari XAMPP Control Panel.
2. Buka `http://localhost/phpmyadmin`.
3. Pilih tab **Import**.
4. Pilih file `install.sql`.
5. Klik **Import** / **Go**.
6. Pastikan database `suara_fasilkom` muncul di panel kiri.
7. Buka aplikasi Suara Fasilkom melalui server PHP/Apache.

Alternatif: impor `schema.sql` terlebih dahulu, lalu `seed_data.sql`.

## Import melalui terminal

```bash
mysql -u root -p < database/install.sql
```

Jika MySQL XAMPP tidak menggunakan password root, tekan Enter saat diminta password. Sesuaikan host, port, username, dan password jika konfigurasi lokal berbeda.

## Data demonstrasi

`seed_data.sql` memasukkan empat laporan contoh, beberapa riwayat, tiga program progres, dua jadwal pemeliharaan, serta beberapa ruangan. Laporan demo ditandai `contoh=1`, `anonim=1`, `user_id=NULL`, dan `owner_hash=NULL`. Tidak ada akun admin atau mahasiswa demo yang dibuat.

Data contoh bukan laporan faktual kampus. Gunakan hanya untuk uji coba tampilan dan alur. Hapus melalui fitur pengelolaan data contoh di aplikasi atau gunakan query pembersihan opsional di bagian akhir `seed_data.sql`.

## Penting untuk anonimitas

Aplikasi menggunakan file rahasia `.sf-anon-key.php` di folder utama aplikasi untuk menghitung HMAC kepemilikan laporan anonim. File ini dibuat oleh `php app.php setup`.

- Jalankan `setup.bat` atau `php app.php setup` setelah import jika aplikasi baru.
- Jangan hapus atau mengganti `.sf-anon-key.php` pada instalasi yang sudah memiliki laporan anonim.
- Backup file tersebut secara privat bersama backup database.
- Jangan commit file tersebut ke GitHub.

## Catatan kompatibilitas

Struktur SQL disusun berdasarkan fungsi `run_setup()` pada `app.php` paket Suara Fasilkom yang diperiksa. Bila source code aplikasi diubah dan skema database ikut berubah, perbarui `schema.sql` agar tetap sinkron.
