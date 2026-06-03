CREATE DATABASE agent_wisata_malang;
USE agent_wisata_malang;

CREATE TABLE pelanggan (
    id_pelanggan   INT AUTO_INCREMENT PRIMARY KEY,
    nama_pelanggan VARCHAR(100) NOT NULL,
    no_telepon     VARCHAR(20)  NOT NULL,
    email          VARCHAR(100),
    kota_asal      VARCHAR(50),
    tgl_daftar     DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE destinasi (
    id_destinasi   INT AUTO_INCREMENT PRIMARY KEY,
    nama_destinasi VARCHAR(100) NOT NULL,
    kategori       ENUM('Alam','Budaya','Sejarah','Petualangan','Religi') NOT NULL,
    lokasi         VARCHAR(100) NOT NULL,
    harga_tiket    DECIMAL(10,2) UNSIGNED NOT NULL DEFAULT 0,
    status         ENUM('Aktif','Tutup') DEFAULT 'Aktif'
);

CREATE TABLE paket_wisata (
    id_paket      INT AUTO_INCREMENT PRIMARY KEY,
    nama_paket    VARCHAR(100)  NOT NULL,
    durasi_hari   INT           NOT NULL DEFAULT 1,
    harga_paket   DECIMAL(12,2) UNSIGNED NOT NULL,
    maks_peserta  INT           NOT NULL DEFAULT 20,
    keterangan    TEXT,
    id_destinasi  INT,
    FOREIGN KEY (id_destinasi) REFERENCES destinasi(id_destinasi)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE pemandu (
    id_pemandu     INT AUTO_INCREMENT PRIMARY KEY,
    nama_pemandu   VARCHAR(100) NOT NULL,
    no_telepon     VARCHAR(20)  NOT NULL,
    spesialisasi   VARCHAR(100),
    tarif_per_hari DECIMAL(10,2) UNSIGNED NOT NULL,
    status         ENUM('Aktif','Tidak Aktif','Cuti') DEFAULT 'Aktif'
);

CREATE TABLE kendaraan (
    id_kendaraan    INT AUTO_INCREMENT PRIMARY KEY,
    jenis_kendaraan ENUM('Mini Bus','Bus Pariwisata','Jeep','SUV','Hiace') NOT NULL,
    nama_kendaraan  VARCHAR(100) NOT NULL,
    no_polisi       VARCHAR(15)  NOT NULL UNIQUE,
    kapasitas_seat  INT          NOT NULL,
    nama_pengemudi  VARCHAR(100) NOT NULL,
    tarif_per_hari  DECIMAL(10,2) UNSIGNED NOT NULL,
    status          ENUM('Tersedia','Dipakai','Servis') DEFAULT 'Tersedia'
);

CREATE TABLE pemesanan (
    id_pemesanan     INT AUTO_INCREMENT PRIMARY KEY,
    kode_pemesanan   VARCHAR(15)   NOT NULL UNIQUE,
    id_pelanggan     INT           NOT NULL,
    id_paket         INT           NOT NULL,
    id_pemandu       INT,
    id_kendaraan     INT,
    tgl_berangkat    DATE          NOT NULL,
    jumlah_peserta   INT UNSIGNED  NOT NULL DEFAULT 1,
    total_harga      DECIMAL(14,2) UNSIGNED NOT NULL,
    status_pemesanan ENUM('Menunggu Konfirmasi','Terkonfirmasi','Selesai','Dibatalkan')
                     DEFAULT 'Menunggu Konfirmasi',
    FOREIGN KEY (id_pelanggan)  REFERENCES pelanggan(id_pelanggan)
        ON DELETE CASCADE  ON UPDATE CASCADE,
    FOREIGN KEY (id_paket)      REFERENCES paket_wisata(id_paket)
        ON DELETE CASCADE  ON UPDATE CASCADE,
    FOREIGN KEY (id_pemandu)    REFERENCES pemandu(id_pemandu)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (id_kendaraan)  REFERENCES kendaraan(id_kendaraan)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE pembayaran (
    id_pembayaran   INT AUTO_INCREMENT PRIMARY KEY,
    kode_pembayaran VARCHAR(15)   NOT NULL UNIQUE,
    id_pemesanan    INT           NOT NULL,
    tgl_bayar       DATE          NOT NULL,
    jumlah_bayar    DECIMAL(14,2) UNSIGNED NOT NULL,
    metode_bayar    ENUM('Transfer Bank','Tunai','QRIS','Kartu Kredit') NOT NULL,
    jenis_bayar     ENUM('Uang Muka','Pelunasan','Pembayaran Penuh') NOT NULL,
    status_bayar    ENUM('Pending','Verified','Gagal') DEFAULT 'Pending',
    FOREIGN KEY (id_pemesanan) REFERENCES pemesanan(id_pemesanan)
        ON DELETE CASCADE ON UPDATE CASCADE
);