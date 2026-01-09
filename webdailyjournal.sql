-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 09 Jan 2026 pada 03.12
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webdailyjournal`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `article`
--

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `judul` text DEFAULT NULL,
  `isi` text DEFAULT NULL,
  `gambar` text DEFAULT NULL,
  `tanggal` datetime NOT NULL DEFAULT current_timestamp(),
  `username` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `article`
--

INSERT INTO `article` (`id`, `judul`, `isi`, `gambar`, `tanggal`, `username`) VALUES
(1, 'Cyber Security', 'Cyber security atau keamanan siber adalah upaya-upaya untuk melindungi sistem digital dari segala kejahatan siber yang mungkin terjadi. Keamanan siber menjadi satu aspek penting bagi setiap orang, organisasi, atau perusahaan. Sebab, di era digital saat ini, canggihnya teknologi juga dibarengi dengan menjamurnya kejahatan siber seperti phising, malware, dan sebagainya.', 'cybersecurity.jpg', '2025-12-18 09:27:39', 'admin'),
(2, 'Data Analyst', 'Data analyst adalah suatu profesi yang bertanggung jawab untuk mengolah data menggunakan sejumlah tools dan menerjemahkannya ke dalam bentuk informasi yang mudah dipahami oleh semua orang. Banyak orang yang mengira bahwa data analyst adalah \"tukang data\" yang tentu membuat pekerjaan ini terlihat sekedar pengolahan data sederhana.', 'dataanalyst.jpg', '2025-12-04 11:02:23', 'admin'),
(3, 'Machine Learning', 'Teknologi machine learning (ML) adalah mesin yang dikembangkan untuk bisa belajar dengan sendirinya tanpa arahan dari penggunanya. Pembelajaran mesin dikembangkan berdasarkan disiplin ilmu lainnya seperti statistika, matematika dan data mining sehingga mesin dapat belajar dengan menganalisa data tanpa perlu di program ulang atau diperintah.', 'machinelearning.jpg', '2025-12-04 11:02:23', 'admin'),
(4, 'WEB3', 'Web3, juga disebut sebagai “Web of the Future”, merupakan revolusi dalam cara kita berinteraksi dengan internet. Konsep ini muncul bersamaan dengan kemajuan teknologi blockchain. Ini menghasilkan paradigma baru di mana pengguna memiliki kendali penuh atas data dan identitas mereka.', 'web3.png', '2025-12-11 09:36:40', 'admin');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `tanggal` datetime NOT NULL DEFAULT current_timestamp(),
  `username` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `gallery`
--

INSERT INTO `gallery` (`id`, `judul`, `gambar`, `tanggal`, `username`) VALUES
(8, 'MIAW', '20260108131854.jpg', '2026-01-08 13:25:53', 'Fajri'),
(9, 'POPPY', '20260108131819.jpg', '2026-01-08 13:25:02', 'Fajri'),
(11, 'NITE', '20260108131804.jpg', '2026-01-08 13:23:40', 'Fajri'),
(12, 'TUTU', '20260108132358.jpg', '2026-01-08 13:23:58', 'Fajri'),
(13, 'LUCK', '20260108132417.jpg', '2026-01-08 13:24:17', 'Fajri'),
(14, 'JOJO', '20260108132438.jpg', '2026-01-08 13:24:38', 'Fajri'),
(15, 'PUFF', '20260108132605.jpg', '2026-01-08 13:26:05', 'Fajri'),
(16, 'LOLO', '20260108132614.jpg', '2026-01-08 13:26:14', 'Fajri');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(60) NOT NULL,
  `password` text NOT NULL,
  `foto` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `foto`) VALUES
(6, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '20260108122919.png'),
(7, 'fajri', 'e10adc3949ba59abbe56e057f20f883e', '20260108123127.png'),
(8, 'danny', '21232f297a57a5a743894a0e4a801fc3', ''),
(9, 'gue', 'e10adc3949ba59abbe56e057f20f883e', ''),
(10, 'saya', 'e10adc3949ba59abbe56e057f20f883e', ''),
(11, 'aku', 'e10adc3949ba59abbe56e057f20f883e', '');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `article`
--
ALTER TABLE `article`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
