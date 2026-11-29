-- ============================================================
-- Suara Fasilkom - Data contoh / demo
-- Jalankan SETELAH schema.sql.
-- Semua laporan contoh diberi contoh=1 dan anonim=1.
-- Tidak membuat akun admin/pengguna dan tidak menyimpan identitas pelapor.
-- Data ini dapat dihapus melalui menu Admin > Pengaturan > Data contoh
-- (atau jalankan query DELETE yang tersedia di bagian akhir file).
-- ============================================================

USE `suara_fasilkom`;
SET NAMES utf8mb4;

-- Tambahan ruangan contoh, aman dijalankan berulang kali.
INSERT IGNORE INTO `ruangan` (`nama`, `gedung`, `keterangan`) VALUES
('FASILKOM 4.74-1', 'Gedung Fasilkom', 'Ruang kelas'),
('LAB JARINGAN', 'Gedung Fasilkom', 'Laboratorium jaringan'),
('RUANG DOSEN', 'Gedung Fasilkom', 'Ruang layanan dosen');

-- Contoh laporan: user_id NULL agar tidak terhubung ke identitas akun.
-- owner_hash NULL berarti ini data demonstrasi, bukan laporan milik akun tertentu.
INSERT IGNORE INTO `laporan`
(`tiket`,`user_id`,`judul`,`isi`,`kategori`,`ruangan_id`,`foto`,`anonim`,`status`,`unit`,`prioritas`,`tersembunyi`,`konfirmasi`,`rating`,`dibuat`,`selesai_pada`,`contoh`,`owner_hash`)
SELECT 'DEMO-2601', NULL,
       'AC ruang laboratorium kurang dingin',
       'Suhu ruangan meningkat saat praktikum siang. Beberapa komputer terasa panas ketika digunakan.',
       'Laboratorium', r.id, NULL, 1, 'diproses', 'Sarpras', 'tinggi', 0, NULL, NULL,
       NOW() - INTERVAL 8 DAY, NULL, 1, NULL
FROM `ruangan` r WHERE r.nama = 'RUANG LAB DASAR 1' LIMIT 1;

INSERT IGNORE INTO `laporan`
(`tiket`,`user_id`,`judul`,`isi`,`kategori`,`ruangan_id`,`foto`,`anonim`,`status`,`unit`,`prioritas`,`tersembunyi`,`konfirmasi`,`rating`,`dibuat`,`selesai_pada`,`contoh`,`owner_hash`)
SELECT 'DEMO-2602', NULL,
       'Koneksi Wi-Fi sering terputus',
       'Koneksi internet terputus beberapa kali pada jam perkuliahan dan mengganggu akses materi.',
       'Jaringan & Wi-Fi', r.id, NULL, 1, 'verifikasi', 'Unit TIK', 'tinggi', 0, NULL, NULL,
       NOW() - INTERVAL 4 DAY, NULL, 1, NULL
FROM `ruangan` r WHERE r.nama = 'FASILKOM 4.78-4' LIMIT 1;

INSERT IGNORE INTO `laporan`
(`tiket`,`user_id`,`judul`,`isi`,`kategori`,`ruangan_id`,`foto`,`anonim`,`status`,`unit`,`prioritas`,`tersembunyi`,`konfirmasi`,`rating`,`dibuat`,`selesai_pada`,`contoh`,`owner_hash`)
SELECT 'DEMO-2603', NULL,
       'Proyektor menampilkan warna tidak normal',
       'Warna tampilan proyektor terlihat kebiruan sehingga teks presentasi sulit dibaca.',
       'Fasilitas & Ruang Kelas', r.id, NULL, 1, 'selesai', 'Sarpras', 'sedang', 0, 'beres', 5,
       NOW() - INTERVAL 20 DAY, NOW() - INTERVAL 12 DAY, 1, NULL
FROM `ruangan` r WHERE r.nama = 'FASILKOM 4.77-2' LIMIT 1;

INSERT IGNORE INTO `laporan`
(`tiket`,`user_id`,`judul`,`isi`,`kategori`,`ruangan_id`,`foto`,`anonim`,`status`,`unit`,`prioritas`,`tersembunyi`,`konfirmasi`,`rating`,`dibuat`,`selesai_pada`,`contoh`,`owner_hash`)
SELECT 'DEMO-2604', NULL,
       'Permintaan perbaikan fasilitas ruang diskusi',
       'Beberapa kursi perlu diperiksa dan diperbaiki agar ruang diskusi dapat digunakan dengan nyaman.',
       'Fasilitas & Ruang Kelas', r.id, NULL, 1, 'menunggu', NULL, 'rendah', 0, NULL, NULL,
       NOW() - INTERVAL 1 DAY, NULL, 1, NULL
FROM `ruangan` r WHERE r.nama = 'FASILKOM 4.76-2' LIMIT 1;

-- Riwayat demo. INSERT ... SELECT membuat query aman jika tiket sudah ada.
INSERT INTO `riwayat` (`laporan_id`,`oleh`,`teks`,`dibuat`)
SELECT l.id, 'Sistem', 'Laporan contoh diterima untuk demonstrasi aplikasi.', l.dibuat
FROM `laporan` l
WHERE l.tiket IN ('DEMO-2601','DEMO-2602','DEMO-2603','DEMO-2604')
  AND NOT EXISTS (
    SELECT 1 FROM `riwayat` h
    WHERE h.laporan_id = l.id AND h.teks = 'Laporan contoh diterima untuk demonstrasi aplikasi.'
  );

INSERT INTO `riwayat` (`laporan_id`,`oleh`,`teks`,`dibuat`)
SELECT l.id, 'Tim Verifikasi', 'Laporan telah diperiksa dan diteruskan ke unit terkait.', l.dibuat + INTERVAL 1 DAY
FROM `laporan` l
WHERE l.tiket IN ('DEMO-2601','DEMO-2602','DEMO-2603')
  AND NOT EXISTS (
    SELECT 1 FROM `riwayat` h
    WHERE h.laporan_id = l.id AND h.oleh = 'Tim Verifikasi'
  );

INSERT INTO `riwayat` (`laporan_id`,`oleh`,`teks`,`dibuat`)
SELECT l.id, 'Sarpras', 'Pemeriksaan awal telah dilakukan. Tindak lanjut dijadwalkan.', NOW() - INTERVAL 2 DAY
FROM `laporan` l
WHERE l.tiket = 'DEMO-2601'
  AND NOT EXISTS (
    SELECT 1 FROM `riwayat` h
    WHERE h.laporan_id = l.id AND h.oleh = 'Sarpras'
  );

-- Contoh program/progres perbaikan.
INSERT INTO `proyek`
(`nama`,`unit`,`progres`,`anggaran`,`target`,`terkait`,`kabar`,`contoh`,`diperbarui`)
SELECT 'Penambahan access point area lantai 4', 'Unit TIK', 45, 'Menyesuaikan pengadaan',
       CURDATE() + INTERVAL 25 DAY, 'DEMO-2602',
       'Pengadaan perangkat sedang diproses.', 1, NOW()
WHERE NOT EXISTS (SELECT 1 FROM `proyek` WHERE `nama` = 'Penambahan access point area lantai 4' AND `contoh` = 1);

INSERT INTO `proyek`
(`nama`,`unit`,`progres`,`anggaran`,`target`,`terkait`,`kabar`,`contoh`,`diperbarui`)
SELECT 'Perbaikan pendingin laboratorium', 'Sarpras', 70, 'Menyesuaikan kebutuhan',
       CURDATE() + INTERVAL 10 DAY, 'DEMO-2601',
       'Pemeriksaan unit dan pengadaan suku cadang.', 1, NOW()
WHERE NOT EXISTS (SELECT 1 FROM `proyek` WHERE `nama` = 'Perbaikan pendingin laboratorium' AND `contoh` = 1);

INSERT INTO `proyek`
(`nama`,`unit`,`progres`,`anggaran`,`target`,`terkait`,`kabar`,`contoh`,`diperbarui`)
SELECT 'Penyempurnaan layanan administrasi digital', 'Bagian Umum', 30, 'Internal',
       CURDATE() + INTERVAL 30 DAY, NULL,
       'Tahap evaluasi alur layanan.', 1, NOW()
WHERE NOT EXISTS (SELECT 1 FROM `proyek` WHERE `nama` = 'Penyempurnaan layanan administrasi digital' AND `contoh` = 1);

-- Contoh jadwal pemeliharaan.
INSERT INTO `jadwal`
(`judul`,`ruangan_id`,`unit`,`mulai`,`sampai`,`jam`,`dampak`,`keterangan`,`status`,`contoh`)
SELECT 'Pemeriksaan AC laboratorium', r.id, 'Sarpras',
       CURDATE() + INTERVAL 2 DAY, CURDATE() + INTERVAL 2 DAY,
       '08.00-12.00', 'sedang',
       'Kegiatan pemeriksaan berkala. Penggunaan ruang dapat sedikit terganggu.',
       'terjadwal', 1
FROM `ruangan` r
WHERE r.nama = 'RUANG LAB DASAR 1'
  AND NOT EXISTS (SELECT 1 FROM `jadwal` WHERE `judul` = 'Pemeriksaan AC laboratorium' AND `contoh` = 1)
LIMIT 1;

INSERT INTO `jadwal`
(`judul`,`ruangan_id`,`unit`,`mulai`,`sampai`,`jam`,`dampak`,`keterangan`,`status`,`contoh`)
SELECT 'Pengecekan access point lantai 4', r.id, 'Unit TIK',
       CURDATE() + INTERVAL 5 DAY, CURDATE() + INTERVAL 5 DAY,
       '18.00-21.00', 'ringan',
       'Koneksi Wi-Fi mungkin terputus sementara selama pengecekan.',
       'terjadwal', 1
FROM `ruangan` r
WHERE r.nama = 'FASILKOM 4.78-4'
  AND NOT EXISTS (SELECT 1 FROM `jadwal` WHERE `judul` = 'Pengecekan access point lantai 4' AND `contoh` = 1)
LIMIT 1;

-- ------------------------------------------------------------
-- OPSIONAL: hapus semua data demo.
-- Periksa dulu sebelum menjalankan. Tidak menghapus akun atau
-- laporan asli (contoh=0).
--
-- DELETE FROM `riwayat`
-- WHERE `laporan_id` IN (SELECT `id` FROM `laporan` WHERE `contoh` = 1);
-- DELETE FROM `laporan` WHERE `contoh` = 1;
-- DELETE FROM `proyek` WHERE `contoh` = 1;
-- DELETE FROM `jadwal` WHERE `contoh` = 1;
-- ------------------------------------------------------------
