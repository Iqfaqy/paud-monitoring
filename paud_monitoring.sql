-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 03:56 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `paud_monitoring`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id_absensi` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `status_kehadiran` enum('hadir','izin','sakit','alpa') NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `absensi`
--


-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_admin` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--


-- --------------------------------------------------------

--
-- Table structure for table `guru`
--

CREATE TABLE `guru` (
  `id_guru` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_guru` varchar(100) DEFAULT NULL,
  `nip` char(20) DEFAULT NULL,
  `jabatan` varchar(50) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `pendidikan_terakhir` varchar(50) DEFAULT NULL,
  `status` enum('aktif','non-aktif') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guru`
--


-- --------------------------------------------------------

--
-- Table structure for table `jurnal_harian`
--

CREATE TABLE `jurnal_harian` (
  `id_jurnal` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `kegiatan_belajar` text DEFAULT NULL,
  `jam_tidur` time DEFAULT NULL,
  `jam_bangun` time DEFAULT NULL,
  `ibadah` varchar(100) DEFAULT NULL,
  `catatan_ortu` text DEFAULT NULL,
  `status` enum('draft','terkirim') NOT NULL DEFAULT 'draft',
  `status_puasa` enum('berpuasa','belajar_berpuasa','tidak_berpuasa') DEFAULT NULL,
  `baca_quran` varchar(255) DEFAULT NULL,
  `catatan_ramadan` text DEFAULT NULL,
  `sahur` varchar(50) DEFAULT NULL,
  `tarawih` varchar(50) DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurnal_harian`
--


-- --------------------------------------------------------

--
-- Table structure for table `kegiatan_foto`
--

CREATE TABLE `kegiatan_foto` (
  `id_foto` int(11) NOT NULL,
  `id_kegiatan` int(11) NOT NULL,
  `nama_file` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kegiatan_foto`
--


-- --------------------------------------------------------

--
-- Table structure for table `kegiatan_pembelajaran`
--

CREATE TABLE `kegiatan_pembelajaran` (
  `id_kegiatan` int(11) NOT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `tema` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kegiatan_pembelajaran`
--


-- --------------------------------------------------------

--
-- Table structure for table `laporan_perkembangan`
--

CREATE TABLE `laporan_perkembangan` (
  `id_laporan` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `semester` enum('Semester 1','Semester 2') DEFAULT NULL,
  `bulan` varchar(20) DEFAULT NULL,
  `berat_badan` decimal(5,2) DEFAULT NULL,
  `tinggi_badan` decimal(5,2) DEFAULT NULL,
  `aspek_perkembangan` varchar(50) NOT NULL,
  `capaian` enum('BSB','BSH','MB','BB') DEFAULT NULL,
  `catatan_guru` text DEFAULT NULL,
  `evaluasi_semester` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_perkembangan`
--


-- --------------------------------------------------------

--
-- Table structure for table `laporan_semester_foto`
--

CREATE TABLE `laporan_semester_foto` (
  `id_foto` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `semester` enum('Semester 1','Semester 2') NOT NULL,
  `tahun` int(11) NOT NULL,
  `aspek_perkembangan` varchar(50) NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_semester_foto`
--


-- --------------------------------------------------------

--
-- Table structure for table `log_reminder_whatsapp`
--

CREATE TABLE `log_reminder_whatsapp` (
  `id_log` int(11) NOT NULL,
  `id_ortu` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `status` enum('pending','terkirim','gagal') NOT NULL DEFAULT 'pending',
  `pesan_error` text DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_reminder_whatsapp`
--


-- --------------------------------------------------------

--
-- Table structure for table `log_uji_whatsapp`
--

CREATE TABLE `log_uji_whatsapp` (
  `id` int(11) NOT NULL,
  `id_ortu` int(11) NOT NULL,
  `nomor_tujuan` varchar(20) NOT NULL,
  `status` enum('pending','terkirim','gagal') NOT NULL DEFAULT 'pending',
  `pesan_error` text DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_uji_whatsapp`
--


-- --------------------------------------------------------

--
-- Table structure for table `orang_tua`
--

CREATE TABLE `orang_tua` (
  `id_ortu` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_ortu` varchar(100) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `nik` char(20) DEFAULT NULL,
  `pekerjaan` varchar(50) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orang_tua`
--


-- --------------------------------------------------------

--
-- Table structure for table `parenting`
--

CREATE TABLE `parenting` (
  `id_parenting` int(11) NOT NULL,
  `judul` varchar(50) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `nama_penulis` varchar(50) DEFAULT NULL,
  `kategori` enum('Pendidikan','Psikologi','Kesehatan','Aktivitas','Teknologi') DEFAULT NULL,
  `sumber_link` varchar(100) DEFAULT NULL,
  `tanggal_post` date DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('draft','published','archived') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parenting`
--


-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_fitur`
--

CREATE TABLE `pengaturan_fitur` (
  `id_pengaturan` int(11) NOT NULL,
  `nama_fitur` varchar(100) NOT NULL,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan_fitur`
--


-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_whatsapp`
--

CREATE TABLE `pengaturan_whatsapp` (
  `id` int(11) NOT NULL,
  `jam_kirim` time NOT NULL DEFAULT '06:30:00',
  `status_aktif` tinyint(1) NOT NULL DEFAULT 0,
  `tanggal_terakhir_dijalankan` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan_whatsapp`
--


-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL,
  `id_ortu` int(11) DEFAULT NULL,
  `nama_siswa` varchar(100) DEFAULT NULL,
  `nis` char(20) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') DEFAULT NULL,
  `tahun_masuk` smallint(6) DEFAULT NULL,
  `status_siswa` enum('Aktif','Lulus') NOT NULL DEFAULT 'Aktif',
  `tahun_lulus` smallint(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `siswa`
--


-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','guru','orang_tua') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--


--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`id_guru`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `jurnal_harian`
--
ALTER TABLE `jurnal_harian`
  ADD PRIMARY KEY (`id_jurnal`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `kegiatan_foto`
--
ALTER TABLE `kegiatan_foto`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `idx_kegiatan_foto` (`id_kegiatan`);

--
-- Indexes for table `kegiatan_pembelajaran`
--
ALTER TABLE `kegiatan_pembelajaran`
  ADD PRIMARY KEY (`id_kegiatan`),
  ADD KEY `id_guru` (`id_guru`);

--
-- Indexes for table `laporan_perkembangan`
--
ALTER TABLE `laporan_perkembangan`
  ADD PRIMARY KEY (`id_laporan`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `laporan_semester_foto`
--
ALTER TABLE `laporan_semester_foto`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `idx_lsf_siswa_periode` (`id_siswa`,`semester`,`tahun`,`aspek_perkembangan`);

--
-- Indexes for table `log_reminder_whatsapp`
--
ALTER TABLE `log_reminder_whatsapp`
  ADD PRIMARY KEY (`id_log`),
  ADD UNIQUE KEY `unique_reminder_ortu_tanggal` (`id_ortu`,`tanggal`);

--
-- Indexes for table `log_uji_whatsapp`
--
ALTER TABLE `log_uji_whatsapp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_log_uji_ortu` (`id_ortu`);

--
-- Indexes for table `orang_tua`
--
ALTER TABLE `orang_tua`
  ADD PRIMARY KEY (`id_ortu`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `parenting`
--
ALTER TABLE `parenting`
  ADD PRIMARY KEY (`id_parenting`);

--
-- Indexes for table `pengaturan_fitur`
--
ALTER TABLE `pengaturan_fitur`
  ADD PRIMARY KEY (`id_pengaturan`),
  ADD UNIQUE KEY `nama_fitur` (`nama_fitur`);

--
-- Indexes for table `pengaturan_whatsapp`
--
ALTER TABLE `pengaturan_whatsapp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `uk_siswa_nis` (`nis`),
  ADD KEY `id_ortu` (`id_ortu`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id_absensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `guru`
--
ALTER TABLE `guru`
  MODIFY `id_guru` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jurnal_harian`
--
ALTER TABLE `jurnal_harian`
  MODIFY `id_jurnal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kegiatan_foto`
--
ALTER TABLE `kegiatan_foto`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kegiatan_pembelajaran`
--
ALTER TABLE `kegiatan_pembelajaran`
  MODIFY `id_kegiatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `laporan_perkembangan`
--
ALTER TABLE `laporan_perkembangan`
  MODIFY `id_laporan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `laporan_semester_foto`
--
ALTER TABLE `laporan_semester_foto`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `log_reminder_whatsapp`
--
ALTER TABLE `log_reminder_whatsapp`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `log_uji_whatsapp`
--
ALTER TABLE `log_uji_whatsapp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orang_tua`
--
ALTER TABLE `orang_tua`
  MODIFY `id_ortu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `parenting`
--
ALTER TABLE `parenting`
  MODIFY `id_parenting` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengaturan_fitur`
--
ALTER TABLE `pengaturan_fitur`
  MODIFY `id_pengaturan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `pengaturan_whatsapp`
--
ALTER TABLE `pengaturan_whatsapp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `guru`
--
ALTER TABLE `guru`
  ADD CONSTRAINT `guru_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `jurnal_harian`
--
ALTER TABLE `jurnal_harian`
  ADD CONSTRAINT `jurnal_harian_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `kegiatan_foto`
--
ALTER TABLE `kegiatan_foto`
  ADD CONSTRAINT `fk_kegiatan_foto_kegiatan` FOREIGN KEY (`id_kegiatan`) REFERENCES `kegiatan_pembelajaran` (`id_kegiatan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `kegiatan_pembelajaran`
--
ALTER TABLE `kegiatan_pembelajaran`
  ADD CONSTRAINT `kegiatan_pembelajaran_ibfk_1` FOREIGN KEY (`id_guru`) REFERENCES `guru` (`id_guru`);

--
-- Constraints for table `laporan_perkembangan`
--
ALTER TABLE `laporan_perkembangan`
  ADD CONSTRAINT `laporan_perkembangan_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `laporan_semester_foto`
--
ALTER TABLE `laporan_semester_foto`
  ADD CONSTRAINT `fk_lsf_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `log_reminder_whatsapp`
--
ALTER TABLE `log_reminder_whatsapp`
  ADD CONSTRAINT `fk_reminder_ortu` FOREIGN KEY (`id_ortu`) REFERENCES `orang_tua` (`id_ortu`) ON DELETE CASCADE;

--
-- Constraints for table `log_uji_whatsapp`
--
ALTER TABLE `log_uji_whatsapp`
  ADD CONSTRAINT `fk_log_uji_ortu` FOREIGN KEY (`id_ortu`) REFERENCES `orang_tua` (`id_ortu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orang_tua`
--
ALTER TABLE `orang_tua`
  ADD CONSTRAINT `orang_tua_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `siswa_ibfk_1` FOREIGN KEY (`id_ortu`) REFERENCES `orang_tua` (`id_ortu`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
