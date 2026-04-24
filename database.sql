CREATE DATABASE IF NOT EXISTS akselerasi_sma_spk CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE akselerasi_sma_spk;

CREATE TABLE IF NOT EXISTS kriteria (
    id_kriteria     INT AUTO_INCREMENT PRIMARY KEY,
    kode            VARCHAR(5)   NOT NULL UNIQUE,
    nama_kriteria   VARCHAR(100) NOT NULL,
    tipe            ENUM('benefit','cost') NOT NULL DEFAULT 'benefit',
    bobot           DECIMAL(5,4) NOT NULL,
    keterangan      TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS siswa (
    id_siswa        INT AUTO_INCREMENT PRIMARY KEY,
    nama            VARCHAR(150) NOT NULL,
    kelas           VARCHAR(20)  NOT NULL,
    c1_nilai_rapor  DECIMAL(5,2) NOT NULL COMMENT 'Nilai Rata-Rata Rapor',
    c2_tes_iq       DECIMAL(5,2) NOT NULL COMMENT 'Hasil Tes IQ',
    c3_potensi_ak   DECIMAL(5,2) NOT NULL COMMENT 'Tes Potensi Akademik',
    c4_psikotes     DECIMAL(3,0) NOT NULL COMMENT 'Hasil Psikotes (1-4)',
    c5_prestasi     DECIMAL(3,0) NOT NULL COMMENT 'Prestasi (1-5)',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS hasil_spk (
    id_hasil        INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa        INT NOT NULL,
    nilai_vi        DECIMAL(8,4) NOT NULL,
    rank_final      INT NOT NULL,
    status          ENUM('LAYAK','TIDAK_LAYAK','MENUNGGU_REVIEW') NOT NULL DEFAULT 'MENUNGGU_REVIEW',
    tanggal_hitung  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS laporan (
    id_laporan          INT AUTO_INCREMENT PRIMARY KEY,
    tanggal             DATE NOT NULL,
    dibuat_oleh         VARCHAR(100) DEFAULT 'Admin',
    status_persetujuan  VARCHAR(50) DEFAULT 'Menunggu',
    catatan             TEXT,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO kriteria (kode, nama_kriteria, tipe, bobot, keterangan) VALUES
('C1', 'Nilai Rapor',          'benefit', 0.3000, 'Indikator utama keberhasilan akademik siswa di sekolah'),
('C2', 'Tes IQ',               'benefit', 0.2500, 'Mengukur potensi kecerdasan intelektual dasar'),
('C3', 'Tes Potensi Akademik', 'benefit', 0.2000, 'Mengukur kemampuan berpikir logis dan analitis'),
('C4', 'Psikotes (Skor)',      'benefit', 0.1500, 'Menilai kesiapan mental, kepribadian, dan kestabilan emosi'),
('C5', 'Prestasi (Skor)',      'benefit', 0.1000, 'Rekam jejak pencapaian prestasi di luar akademik');

INSERT INTO siswa (nama, kelas, c1_nilai_rapor, c2_tes_iq, c3_potensi_ak, c4_psikotes, c5_prestasi) VALUES
('Restika Kirania Maharani',           'XII IPA 1', 88.5,  125, 87,   4, 4),
('Nayla Aziza',                        'XII IPA 1', 85.0,  118, 82,   3, 3),
('Geovanny Drilian Alberto',           'XII IPA 2', 91.2,  130, 92,   4, 5),
('Ayunda Galuh Kartikasari',           'XII IPA 2', 79.5,  110, 75,   2, 2),
('Puji Chilas Nazrurrifan',            'XII IPA 1', 86.8,  122, 85,   3, 3),
('Alya Adnina Windari',                'XII IPA 3', 93.0,  135, 95,   4, 5),
('Fadhiil Dwi Febrian',                'XII IPA 2', 83.2,  112, 84.6, 3, 2),
('Dian Nauli Napitupulu',              'XII IPA 1', 82.3,  119, 80,   3, 3),
('Anggita Dwi Putri Fiandari',         'XII IPA 3', 87.5,  124, 86,   4, 4),
('Nazwa Aurellia Sifa',                'XII IPA 2', 95.0,  128, 90,   4, 3),
('Rania Putri Zayyanti',               'XII IPA 1', 84.0,  116, 79,   2, 2),
('Trista Putri Maurineta',             'XII IPA 3', 90.5,  132, 93,   4, 5),
('Muhammad Isa Rodhiyaallahuanhu',     'XII IPA 2', 78.0,  108, 73,   2, 2),
('Inayah Putri Wibowo',                'XII IPA 1', 85.5,  120, 83,   3, 3),
('Claudya Raden Roro Audrey L.P.P.',   'XII IPA 3', 88.0,  126, 88,   4, 4),
('Yunita Ardyanti',                    'XII IPA 2', 83.5,  117, 81,   3, 2),
('Bilbina Bayuti Anugera Ramadhani',   'XII IPA 1', 86.4,  121, 84.6, 3, 3),
('Shafa Al Fitri Maheswari',           'XII IPA 3', 92.0,  133, 94,   4, 5),
('Nadia Febriana Salsabila',           'XII IPA 2', 80.5,  113, 76,   2, 2),
('Gandys Nabila Rizkina Soelistijono', 'XII IPA 1', 86.0,  123, 85,   3, 4),
('Aniisa Ainur Rahma',                 'XII IPA 3', 89.5,  127, 89,   4, 4),
('Agnes Levina Adiyanti',              'XII IPA 2', 81.0,  114, 77,   2, 2),
('Hashifa Nadhifatul Aini',            'XII IPA 1', 87.0,  122, 86,   3, 3),
('Rayyifah Fadhilah Rizvananda',       'XII IPA 3', 94.5,  138, 96,   4, 5),
('Keisya Athiya Tsabita Pribadi',      'XII IPA 2', 83.0,  116, 80,   3, 3),
('Virginia Dyah Btari',                'XII IPA 1', 76.5,  105, 70,   2, 2),
('Mutiara Dwi Artono',                 'XII IPA 3', 91.0,  131, 92,   4, 5),
('Lauda Muhammad Betayara',            'XII IPA 2', 84.5,  118, 82,   3, 3);
