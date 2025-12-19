-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 19 Des 2025 pada 09.02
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
-- Database: `rumah_makan_pos`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `kasir`
--

CREATE TABLE `kasir` (
  `id_kasir` int(11) NOT NULL,
  `nama_kasir` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('CASHIER','ADMIN') DEFAULT 'CASHIER'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kasir`
--

INSERT INTO `kasir` (`id_kasir`, `nama_kasir`, `email`, `password`, `role`) VALUES
(1, 'Livia', 'gudanghw4@gmail.com', '$2y$10$NeMv9.76dtKIzKVMo6xT9O0TDzEUxgBtw.mdlcH8B.6XtqnqH/9LC', 'CASHIER'),
(2, 'AdminResto', 'gudanghw3@gmail.com', '$2y$10$TvBjxxUB9e7hWxX1XF6nougQF2CQCAhFWlmZyiY7TYffvYlv7bul6', 'ADMIN'),
(4, 'Lola', 'gudanghw2@gmail.com', '$2y$10$aCgcjwXA185FcuSvht0cKOXtBWvBbHr1bZb0WSOLtKyE7At1ykREm', 'CASHIER');

-- --------------------------------------------------------

--
-- Struktur dari tabel `meja`
--

CREATE TABLE `meja` (
  `id_meja` int(11) NOT NULL,
  `nomor_meja` varchar(10) DEFAULT NULL,
  `kapasitas` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `meja`
--

INSERT INTO `meja` (`id_meja`, `nomor_meja`, `kapasitas`) VALUES
(1, '14', 4),
(2, '01', 4),
(3, '02', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `menu`
--

CREATE TABLE `menu` (
  `id_menu` int(11) NOT NULL,
  `nama_menu` varchar(100) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `menu`
--

INSERT INTO `menu` (`id_menu`, `nama_menu`, `harga`) VALUES
(1, 'Asam Ikan', 17500),
(2, 'Ayam Goreng', 22750),
(3, 'Bayam', 19500),
(4, 'Burung Goreng', 22750),
(5, 'Kepala Ikan', 150500),
(6, 'Telor Ikan', 28600),
(7, 'Tempe Teri', 20000),
(8, 'Urap', 19500),
(9, 'Nasi Putih', 9900);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pajak_service`
--

CREATE TABLE `pajak_service` (
  `id_pajak` int(11) NOT NULL,
  `id_transaksi` bigint(20) DEFAULT NULL,
  `jenis` enum('SERVICE','PB1') DEFAULT NULL,
  `persentase` decimal(5,2) DEFAULT NULL,
  `nilai` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pajak_service`
--

INSERT INTO `pajak_service` (`id_pajak`, `id_transaksi`, `jenis`, `persentase`, `nilai`) VALUES
(1, 1, 'SERVICE', 2.50, 8073),
(2, 1, 'PB1', 10.00, 33097),
(3, 2, 'SERVICE', 2.50, 3545),
(4, 2, 'PB1', 10.00, 14180);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset`
--

CREATE TABLE `password_reset` (
  `id` int(11) NOT NULL,
  `kasir_id` int(11) NOT NULL,
  `token_hash` varchar(64) NOT NULL,
  `expired_at` datetime NOT NULL,
  `used` tinyint(4) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `password_reset`
--

INSERT INTO `password_reset` (`id`, `kasir_id`, `token_hash`, `expired_at`, `used`) VALUES
(1, 2, '95f6d7c40c0ba34452ca4e99abf76506bb03e0b5f95f884c675a568e51c132ae', '2025-12-18 18:24:07', 0),
(2, 1, '88b19f9df92488081b56659a477581ca646b4bbec3906ee1691605804689d086', '2025-12-18 18:42:52', 0),
(3, 1, '9c9fb2b61a40337b0612fb89a7f64913d5dbc359b9087029c47e431676d5ad2d', '2025-12-18 18:46:44', 0),
(4, 1, 'd087b731769777e23f5c18399b0d91c266bc5c4e7050202b59bec57d30a84138', '2025-12-18 18:49:37', 0),
(5, 1, '69476bef9f0d08f5c83a8c180a1f33a38c2489b90c9ad6f3e4b7f416dbb60322', '2025-12-18 18:54:27', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` bigint(20) NOT NULL,
  `id_transaksi` bigint(20) DEFAULT NULL,
  `metode` enum('CASH','DEBIT','QRIS') DEFAULT NULL,
  `bayar` int(11) DEFAULT NULL,
  `kembalian` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_transaksi`, `metode`, `bayar`, `kembalian`) VALUES
(1, 1, 'CASH', 400000, 35930),
(2, 2, 'CASH', 159525, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `reset_manual`
--

CREATE TABLE `reset_manual` (
  `id` int(11) NOT NULL,
  `kasir_id` int(11) NOT NULL,
  `kode_hash` varchar(64) NOT NULL,
  `expired_at` datetime NOT NULL,
  `used` tinyint(4) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `restoran`
--

CREATE TABLE `restoran` (
  `id_restoran` int(11) NOT NULL,
  `nama_restoran` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `telepon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `restoran`
--

INSERT INTO `restoran` (`id_restoran`, `nama_restoran`, `alamat`, `telepon`) VALUES
(1, 'Rumah Makan HW', 'Komplek Griya Inti Santosa\r\n Jl. Griya Agung No.62 Blok N3/18\r\n Sunter Agung, Jakarta Utara', '6404105, 6409683');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` bigint(20) NOT NULL,
  `no_struk` varchar(30) DEFAULT NULL,
  `id_restoran` int(11) DEFAULT NULL,
  `id_kasir` int(11) DEFAULT NULL,
  `id_meja` int(11) DEFAULT NULL,
  `pax` int(11) DEFAULT NULL,
  `tanggal` datetime DEFAULT NULL,
  `subtotal` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `status` enum('OPEN','CLOSED') DEFAULT 'CLOSED'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `no_struk`, `id_restoran`, `id_kasir`, `id_meja`, `pax`, `tanggal`, `subtotal`, `total`, `status`) VALUES
(1, 'A18000022970', 1, 1, 1, 3, '2018-09-15 14:00:00', 322900, 364070, 'CLOSED'),
(2, 'TRX1766069839', 1, 1, 1, 2, '2025-12-18 21:57:19', 141800, 159525, 'CLOSED');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi_detail`
--

CREATE TABLE `transaksi_detail` (
  `id_detail` bigint(20) NOT NULL,
  `id_transaksi` bigint(20) DEFAULT NULL,
  `id_menu` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  `subtotal` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi_detail`
--

INSERT INTO `transaksi_detail` (`id_detail`, `id_transaksi`, `id_menu`, `qty`, `harga`, `subtotal`) VALUES
(1, 1, 1, 1, 17500, 17500),
(2, 1, 2, 1, 22750, 22750),
(3, 1, 3, 1, 19500, 19500),
(4, 1, 4, 1, 22750, 22750),
(5, 1, 5, 1, 150500, 150500),
(6, 1, 6, 1, 28600, 28600),
(7, 1, 7, 1, 20000, 20000),
(8, 1, 8, 1, 19500, 19500),
(9, 1, 9, 2, 9900, 19800),
(10, 2, 1, 1, 17500, 17500),
(11, 2, 2, 2, 22750, 45500),
(12, 2, 3, 1, 19500, 19500),
(13, 2, 9, 2, 9900, 19800),
(14, 2, 7, 1, 20000, 20000),
(15, 2, 8, 1, 19500, 19500);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `kasir`
--
ALTER TABLE `kasir`
  ADD PRIMARY KEY (`id_kasir`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `meja`
--
ALTER TABLE `meja`
  ADD PRIMARY KEY (`id_meja`);

--
-- Indeks untuk tabel `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id_menu`);

--
-- Indeks untuk tabel `pajak_service`
--
ALTER TABLE `pajak_service`
  ADD PRIMARY KEY (`id_pajak`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indeks untuk tabel `password_reset`
--
ALTER TABLE `password_reset`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_transaksi` (`id_transaksi`);

--
-- Indeks untuk tabel `reset_manual`
--
ALTER TABLE `reset_manual`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `restoran`
--
ALTER TABLE `restoran`
  ADD PRIMARY KEY (`id_restoran`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD UNIQUE KEY `no_struk` (`no_struk`),
  ADD KEY `id_restoran` (`id_restoran`),
  ADD KEY `id_kasir` (`id_kasir`),
  ADD KEY `id_meja` (`id_meja`);

--
-- Indeks untuk tabel `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_transaksi` (`id_transaksi`),
  ADD KEY `id_menu` (`id_menu`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `kasir`
--
ALTER TABLE `kasir`
  MODIFY `id_kasir` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `meja`
--
ALTER TABLE `meja`
  MODIFY `id_meja` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `menu`
--
ALTER TABLE `menu`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `pajak_service`
--
ALTER TABLE `pajak_service`
  MODIFY `id_pajak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `password_reset`
--
ALTER TABLE `password_reset`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `reset_manual`
--
ALTER TABLE `reset_manual`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `restoran`
--
ALTER TABLE `restoran`
  MODIFY `id_restoran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  MODIFY `id_detail` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `pajak_service`
--
ALTER TABLE `pajak_service`
  ADD CONSTRAINT `pajak_service_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`);

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`);

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`id_restoran`) REFERENCES `restoran` (`id_restoran`),
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`id_kasir`) REFERENCES `kasir` (`id_kasir`),
  ADD CONSTRAINT `transaksi_ibfk_3` FOREIGN KEY (`id_meja`) REFERENCES `meja` (`id_meja`);

--
-- Ketidakleluasaan untuk tabel `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD CONSTRAINT `transaksi_detail_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`),
  ADD CONSTRAINT `transaksi_detail_ibfk_2` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
