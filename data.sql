USE agent_wisata_malang;

INSERT INTO pelanggan (nama_pelanggan, no_telepon, email, kota_asal) VALUES
('Budi Santoso',     '081234567801', 'budi@gmail.com',    'Malang'),
('Siti Rahayu',      '081234567802', 'siti@gmail.com',    'Surabaya'),
('Ahmad Fauzi',      '081234567803', 'ahmad@yahoo.com',   'Malang'),
('Dewi Lestari',     '081234567804', 'dewi@gmail.com',    'Batu'),
('Eko Prasetyo',     '081234567805', 'eko@gmail.com',     'Malang'),
('Fitria Anggraeni', '081234567806', 'fitria@gmail.com',  'Surabaya'),
('Galih Purnomo',    '081234567807', 'galih@yahoo.com',   'Malang'),
('Hana Septiana',    '081234567808', 'hana@gmail.com',    'Batu'),
('Irwan Hidayat',    '081234567809', 'irwan@gmail.com',   'Malang'),
('Juwita Permata',   '081234567810', 'juwita@gmail.com',  'Jakarta');

INSERT INTO destinasi (nama_destinasi, kategori, lokasi, harga_tiket) VALUES
('Bromo Tengger Semeru', 'Alam',        'Probolinggo',      250000),
('Coban Rondo',          'Alam',        'Pujon, Malang',     25000),
('Jatim Park 1',         'Petualangan', 'Batu',             100000),
('Museum Angkut',        'Budaya',      'Batu',             100000),
('Pantai Balekambang',   'Alam',        'Bantur, Malang',    15000),
('Kebun Teh Wonosari',   'Alam',        'Lawang, Malang',    30000),
('Candi Singosari',      'Sejarah',     'Singosari, Malang', 10000),
('Pantai Tiga Warna',    'Alam',        'Donomulyo, Malang',150000),
('Kampung Warna-Warni',  'Budaya',      'Jodipan, Malang',    5000),
('Gunung Arjuno',        'Petualangan', 'Lawang, Malang',    25000);

INSERT INTO paket_wisata (nama_paket, durasi_hari, harga_paket, maks_peserta, keterangan, id_destinasi) VALUES
('Bromo Sunrise',        2,  850000, 20, 'Termasuk jeep, penginapan & makan',        1),
('Malang City Tour',     1,  350000, 30, 'Keliling kota Malang + makan siang',        9),
('Batu Fun Package',     1,  450000, 25, 'Jatim Park 1 + Museum Angkut',              3),
('Pantai Selatan',       1,  300000, 30, 'Balekambang & Pantai Tiga Warna',           5),
('Malang-Batu 2D1N',     2,  750000, 20, 'Jelajah Malang & Batu dengan penginapan',  1),
('Heritage Malang Tour', 1,  200000, 40, 'Candi Singosari + kawasan kota tua',        7),
('Pendakian Arjuno',     3,  950000, 12, 'Lengkap dengan pemandu & perlengkapan',    10),
('Coban Waterfall Tour', 1,  275000, 25, 'Keliling air terjun Malang',                2),
('Family Day Malang',    1,  500000, 30, 'Paket keluarga: kebun teh + predator park', 6),
('Kuliner Malang Tour',  1,  250000, 20, 'Bakso, rawon, sambel tumpang + city tour',  9);

INSERT INTO pemandu (nama_pemandu, no_telepon, spesialisasi, tarif_per_hari) VALUES
('Rizal Aditya',     '082100000001', 'Bromo & Semeru',         300000),
('Sumarni Wati',     '082100000002', 'Kota Malang & Heritage', 250000),
('Bambang Irawan',   '082100000003', 'Batu & Wisata Alam',     350000),
('Citra Maharani',   '082100000004', 'Pantai Selatan Malang',  275000),
('Dodi Kurniawan',   '082100000005', 'Pendakian & Adventure',  400000),
('Erna Puspitasari', '082100000006', 'Wisata Budaya & Religi', 300000),
('Fajar Nugroho',    '082100000007', 'Bromo & Arjuno',         350000),
('Gita Safitri',     '082100000008', 'Family Tour & Edukasi',  250000),
('Hendra Wijaya',    '082100000009', 'Air Terjun & Alam',      275000),
('Ika Ratnasari',    '082100000010', 'City Tour & Kuliner',    250000);

INSERT INTO kendaraan (jenis_kendaraan, nama_kendaraan, no_polisi, kapasitas_seat, nama_pengemudi, tarif_per_hari) VALUES
('Hiace',          'Toyota Hiace Premio',     'N 1234 AA', 15, 'Sutrisno',        600000),
('Hiace',          'Toyota Hiace Commuter',   'N 2345 BB', 14, 'Wahyu Santoso',   550000),
('Mini Bus',       'Isuzu Elf NLR',           'N 3456 CC', 19, 'Agus Purnomo',    700000),
('Bus Pariwisata', 'Mercedes-Benz OH 1521',   'N 5678 EE', 45, 'Suparman',       1500000),
('Bus Pariwisata', 'Hino RN 285',             'N 6789 FF', 40, 'Sugeng Raharjo', 1300000),
('Jeep',           'Jeep Willys Bromo 1',     'N 7890 GG',  6, 'Misdi',           350000),
('Jeep',           'Jeep Willys Bromo 2',     'N 8901 HH',  6, 'Sarno',           350000),
('Jeep',           'Jeep Willys Bromo 3',     'N 9012 II',  6, 'Ponimin',         350000),
('SUV',            'Toyota Fortuner',         'N 0123 JJ',  7, 'Edi Susanto',     800000),
('SUV',            'Mitsubishi Pajero Sport', 'N 1111 KK',  7, 'Rudi Hermawan',   850000);

INSERT INTO pemesanan (kode_pemesanan, id_pelanggan, id_paket, id_pemandu, id_kendaraan, tgl_berangkat, jumlah_peserta, total_harga, status_pemesanan) VALUES
('BK-2026-001',  1,  1,  1, 6, '2026-01-20',  4,  3400000, 'Selesai'),
('BK-2026-002',  2,  2,  2, 1, '2026-01-25',  8,  2800000, 'Selesai'),
('BK-2026-003',  3,  3,  3, 2, '2026-02-14',  6,  2700000, 'Selesai'),
('BK-2026-004',  4,  4,  4, 3, '2026-02-20', 10,  3000000, 'Selesai'),
('BK-2026-005',  5,  5,  3, 2, '2026-03-05',  2,  1500000, 'Selesai'),
('BK-2026-006',  6,  6,  6, 1, '2026-03-15',  5,  1000000, 'Selesai'),
('BK-2026-007',  7,  7,  5, 9, '2026-04-10',  3,  2850000, 'Selesai'),
('BK-2026-008',  8,  8,  9, 2, '2026-04-18',  6,  1650000, 'Selesai'),
('BK-2026-009',  9,  9,  8, 3, '2026-05-01', 12,  6000000, 'Selesai'),
('BK-2026-010', 10, 10, 10, 1, '2026-05-20',  4,  1000000, 'Selesai'),
('BK-2026-011',  1,  1,  1, 6, '2026-06-01',  4,  3400000, 'Terkonfirmasi'),
('BK-2026-012',  3,  2,  7, 7, '2026-06-10',  2,   700000, 'Terkonfirmasi'),
('BK-2026-013',  5,  5,  3, 2, '2026-07-05',  8,  6000000, 'Menunggu Konfirmasi'),
('BK-2026-014',  7,  4,  4, 3, '2026-07-15', 15,  4500000, 'Menunggu Konfirmasi'),
('BK-2026-015',  9,  7,  5, 9, '2026-08-01',  4,  3800000, 'Terkonfirmasi');

INSERT INTO pembayaran (kode_pembayaran, id_pemesanan, tgl_bayar, jumlah_bayar, metode_bayar, jenis_bayar, status_bayar) VALUES
('PAY-2026-001',  1, '2026-01-05', 1700000, 'Transfer Bank', 'Uang Muka',        'Verified'),
('PAY-2026-002',  1, '2026-01-19', 1700000, 'Transfer Bank', 'Pelunasan',        'Verified'),
('PAY-2026-003',  2, '2026-01-10', 2800000, 'QRIS',          'Pembayaran Penuh', 'Verified'),
('PAY-2026-004',  3, '2026-02-01', 2700000, 'Transfer Bank', 'Pembayaran Penuh', 'Verified'),
('PAY-2026-005',  4, '2026-02-05', 1500000, 'Transfer Bank', 'Uang Muka',        'Verified'),
('PAY-2026-006',  4, '2026-02-19', 1500000, 'Tunai',         'Pelunasan',        'Verified'),
('PAY-2026-007',  5, '2026-03-01', 1500000, 'QRIS',          'Pembayaran Penuh', 'Verified'),
('PAY-2026-008',  6, '2026-03-10',  500000, 'Tunai',         'Uang Muka',        'Verified'),
('PAY-2026-009',  6, '2026-03-14',  500000, 'Tunai',         'Pelunasan',        'Verified'),
('PAY-2026-010',  7, '2026-04-01', 1425000, 'Transfer Bank', 'Uang Muka',        'Verified'),
('PAY-2026-011',  7, '2026-04-09', 1425000, 'Transfer Bank', 'Pelunasan',        'Verified'),
('PAY-2026-012',  8, '2026-04-15', 1650000, 'Transfer Bank', 'Pembayaran Penuh', 'Verified'),
('PAY-2026-013',  9, '2026-05-01', 3000000, 'Transfer Bank', 'Uang Muka',        'Verified'),
('PAY-2026-014',  9, '2026-05-10', 3000000, 'Transfer Bank', 'Pelunasan',        'Verified'),
('PAY-2026-015', 10, '2026-05-20', 1000000, 'Tunai',         'Pembayaran Penuh', 'Verified'),
('PAY-2026-016', 11, '2026-06-01', 1700000, 'Transfer Bank', 'Uang Muka',        'Verified'),
('PAY-2026-017', 12, '2026-06-10',  350000, 'QRIS',          'Uang Muka',        'Verified'),
('PAY-2026-018', 13, '2026-07-01', 3000000, 'Transfer Bank', 'Uang Muka',        'Pending'),
('PAY-2026-019', 14, '2026-07-10', 2250000, 'Transfer Bank', 'Uang Muka',        'Pending'),
('PAY-2026-020', 15, '2026-08-01', 1900000, 'Transfer Bank', 'Uang Muka',        'Verified');