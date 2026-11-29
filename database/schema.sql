-- ============================================================
-- Suara Fasilkom
-- Skema database MySQL / MariaDB
-- Sumber struktur: app.php pada paket Suara_Fasilkom_PRIVASI_TEMA_POPUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS `suara_fasilkom`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `suara_fasilkom`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE TABLE IF NOT EXISTS `users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nama` VARCHAR(60) NOT NULL,
  `email` VARCHAR(120) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `role` ENUM('user','admin','owner') NOT NULL DEFAULT 'user',
  `dibuat` DATETIME NOT NULL,
  `unit` VARCHAR(40) DEFAULT NULL,
  `notif_dibaca` DATETIME DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `ruangan` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nama` VARCHAR(80) NOT NULL,
  `gedung` VARCHAR(80) DEFAULT NULL,
  `keterangan` VARCHAR(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ruangan_nama` (`nama`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `laporan` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `tiket` VARCHAR(20) NOT NULL,
  `user_id` INT DEFAULT NULL,
  `judul` VARCHAR(90) NOT NULL,
  `isi` TEXT NOT NULL,
  `kategori` VARCHAR(40) NOT NULL,
  `ruangan_id` INT DEFAULT NULL,
  `foto` VARCHAR(80) DEFAULT NULL,
  `anonim` TINYINT(1) NOT NULL DEFAULT 1,
  `status` ENUM('menunggu','verifikasi','diproses','selesai','ditolak','digabung','dibatalkan')
    NOT NULL DEFAULT 'menunggu',
  `unit` VARCHAR(40) DEFAULT NULL,
  `prioritas` ENUM('rendah','sedang','tinggi') NOT NULL DEFAULT 'sedang',
  `tersembunyi` TINYINT(1) NOT NULL DEFAULT 0,
  `konfirmasi` ENUM('beres','belum') DEFAULT NULL,
  `rating` TINYINT DEFAULT NULL,
  `dibuat` DATETIME NOT NULL,
  `selesai_pada` DATETIME DEFAULT NULL,
  `digabung_ke` INT DEFAULT NULL,
  `dup_count` INT NOT NULL DEFAULT 0,
  `catatan_pelapor` TEXT DEFAULT NULL,
  `konfirmasi_baru` TINYINT(1) NOT NULL DEFAULT 0,
  `contoh` TINYINT(1) NOT NULL DEFAULT 0,
  `owner_hash` CHAR(64) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_laporan_tiket` (`tiket`),
  KEY `idx_laporan_status` (`status`),
  KEY `idx_laporan_user_id` (`user_id`),
  KEY `idx_laporan_ruangan_id` (`ruangan_id`),
  KEY `idx_laporan_owner_hash` (`owner_hash`),
  CONSTRAINT `fk_laporan_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_laporan_ruangan`
    FOREIGN KEY (`ruangan_id`) REFERENCES `ruangan` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `riwayat` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `laporan_id` INT NOT NULL,
  `oleh` VARCHAR(60) NOT NULL,
  `teks` TEXT NOT NULL,
  `foto` VARCHAR(80) DEFAULT NULL,
  `dibuat` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_riwayat_laporan_id` (`laporan_id`),
  CONSTRAINT `fk_riwayat_laporan`
    FOREIGN KEY (`laporan_id`) REFERENCES `laporan` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `dukungan` (
  `laporan_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  PRIMARY KEY (`laporan_id`, `user_id`),
  CONSTRAINT `fk_dukungan_laporan`
    FOREIGN KEY (`laporan_id`) REFERENCES `laporan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_dukungan_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `jadwal` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `judul` VARCHAR(90) NOT NULL,
  `ruangan_id` INT DEFAULT NULL,
  `unit` VARCHAR(40) NOT NULL,
  `mulai` DATE NOT NULL,
  `sampai` DATE DEFAULT NULL,
  `jam` VARCHAR(40) DEFAULT NULL,
  `dampak` ENUM('ringan','sedang','berat') NOT NULL DEFAULT 'sedang',
  `keterangan` TEXT DEFAULT NULL,
  `status` ENUM('terjadwal','selesai','batal') NOT NULL DEFAULT 'terjadwal',
  `contoh` TINYINT(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_jadwal_mulai` (`mulai`),
  CONSTRAINT `fk_jadwal_ruangan`
    FOREIGN KEY (`ruangan_id`) REFERENCES `ruangan` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `proyek` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nama` VARCHAR(100) NOT NULL,
  `unit` VARCHAR(40) NOT NULL,
  `progres` TINYINT NOT NULL DEFAULT 0,
  `anggaran` VARCHAR(60) DEFAULT NULL,
  `target` DATE DEFAULT NULL,
  `terkait` VARCHAR(400) DEFAULT NULL,
  `kabar` VARCHAR(160) DEFAULT NULL,
  `contoh` TINYINT(1) NOT NULL DEFAULT 0,
  `diperbarui` DATETIME NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `catatan` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `laporan_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `teks` TEXT NOT NULL,
  `dibuat` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_catatan_laporan_id` (`laporan_id`),
  KEY `idx_catatan_user_id` (`user_id`),
  CONSTRAINT `fk_catatan_laporan`
    FOREIGN KEY (`laporan_id`) REFERENCES `laporan` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_catatan_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pengaturan` (
  `kunci` VARCHAR(40) NOT NULL,
  `nilai` TEXT DEFAULT NULL,
  PRIMARY KEY (`kunci`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- Data master ruangan awal (aman dijalankan berulang kali).
INSERT IGNORE INTO `ruangan` (`nama`, `gedung`, `keterangan`) VALUES
('FASILKOM 4.78-4', 'Gedung Fasilkom', 'Ruang kelas'),
('FASILKOM 4.77-2', 'Gedung Fasilkom', 'Ruang kelas'),
('FASILKOM 4.76-2', 'Gedung Fasilkom', 'Ruang kelas'),
('FASILKOM 4.75-2', 'Gedung Fasilkom', 'Ruang kelas'),
('RUANG LAB DASAR 1', 'Laboratorium Dasar', 'Laboratorium komputer'),
('RUANG LAB DASAR 2', 'Laboratorium Dasar', 'Laboratorium komputer');
