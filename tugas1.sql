--=================================================================
--  Rifqy Al Faridzhi
--  D0224505
--  Informatika C
--  ===============================================================

--Membuat table pekerjaan
CREATE TABLE pekerjaan (
    id_pekerjaan SERIAL PRIMARY KEY,
    nama_pekerjaan VARCHAR(100) NOT NULL
);

--Membuat table pekerja
CREATE TABLE pekerja (
    id_pekerja SERIAL PRIMARY KEY,
    nama_pekerja VARCHAR(150) NOT NULL,
    id_pekerjaan INT NOT NULL REFERENCES pekerjaan(id_pekerjaan),
    gaji NUMERIC(12,2),
    tanggal_masuk DATE
);

--membuat table projek
CREATE TABLE projek (
    id_projek SERIAL PRIMARY KEY,
    nama_projek VARCHAR(150) NOT NULL,
    id_pekerja INT NOT NULL REFERENCES pekerja(id_pekerja),
    tanggal_mulai DATE,
    tanggal_selesai DATE
);

--Insert data perkejaan
INSERT INTO pekerjaan (nama_pekerjaan) VALUES
('Software Engineer'),
('UI/UX Designer'),
('Project Manager'),
('Data Analyst'),
('Quality Assurance'),
('HRD'),
('Finance Officer'),
('Marketing Specialist'),
('DevOps Engineer'),
('Network Administrator'),
('Business Analyst'),
('Customer Support'),
('Content Writer'),
('Product Owner'),
('Security Engineer');

--insert data pekerja
INSERT INTO pekerja (nama_pekerja, id_pekerjaan, gaji, tanggal_masuk) VALUES
('Ahmad Fajar', 1, 10000000, '2021-01-10'),
('Budi Santoso', 2, 8500000, '2021-03-15'),
('Citra Dewi', 3, 15000000, '2020-11-01'),
('Dewi Maharani', 4, 9000000, '2022-05-20'),
('Eko Prasetyo', 5, 8000000, '2021-08-12'),
('Fajar Wibowo', 6, 7000000, '2022-01-05'),
('Gita Lestari', 7, 7500000, '2020-06-17'),
('Hari Purnama', 8, 9000000, '2019-09-09'),
('Ika Nurhasanah', 9, 12000000, '2021-02-28'),
('Joko Kurniawan', 10, 9500000, '2018-12-03'),
('Kirana Ayu', 11, 13000000, '2019-03-11'),
('Lukman Hakim', 12, 6000000, '2022-07-21'),
('Mira Sari', 13, 6500000, '2020-04-14'),
('Nanda Pratama', 14, 14000000, '2021-10-30'),
('Oki Rahman', 15, 11000000, '2019-01-25');

--insert data projek
INSERT INTO projek (nama_projek, id_pekerja, tanggal_mulai, tanggal_selesai) VALUES
('Aplikasi Mobile Banking', 1, '2023-01-01', '2023-06-30'),
('Redesign Website Perusahaan', 2, '2023-02-15', '2023-05-15'),
('Implementasi ERP', 3, '2022-08-01', '2023-01-31'),
('Analisis Data Penjualan', 4, '2023-03-01', '2023-04-15'),
('Testing Sistem HRD', 5, '2023-01-20', '2023-03-10'),
('Rekrutmen Karyawan Baru', 6, '2023-04-01', '2023-04-30'),
('Laporan Keuangan Tahunan', 7, '2022-12-01', '2023-01-15'),
('Kampanye Marketing Q2', 8, '2023-03-10', '2023-06-10'),
('CI/CD Pipeline Automation', 9, '2023-01-05', '2023-02-20'),
('Maintenance Jaringan Kantor', 10, '2023-02-01', '2023-03-01'),
('Analisis Requirement Client', 11, '2023-01-18', '2023-02-25'),
('Support Sistem Customer', 12, '2023-01-01', '2023-01-31'),
('Penulisan Konten Website', 13, '2023-02-20', '2023-03-20'),
('Pengembangan Produk Baru', 14, '2023-01-10', '2023-06-30'),
('Audit Keamanan Sistem', 15, '2023-03-01', '2023-05-01');