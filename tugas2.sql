--=================================================================
--  Rifqy Al Faridzhi
--  D0224505
--  Informatika C
--  ===============================================================

--PERINTAH WHERE

--Mencari pekerja dengan pekerjaan tertentu
SELECT p.nama_pekerja, k.nama_pekerjaan
FROM pekerja p
JOIN pekerjaan k ON p.id_pekerjaan = k.id_pekerjaan
WHERE k.nama_pekerjaan = 'Software Engineer';

--Menampilkan projek yang dikerjakan oleh pekerja tertentu
SELECT nama_projek, tanggal_mulai, tanggal_selesai
FROM projek
WHERE id_pekerja = 3;

--Mencari pekerja dengan gaji di atas 10 juta
SELECT nama_pekerja, gaji
FROM pekerja
WHERE gaji > 10000000;

--PERINTAH WHERE

--Mencari pekerja yang masuk antara tahun 2020 – 2022
SELECT nama_pekerja, tanggal_masuk
FROM pekerja
WHERE tanggal_masuk BETWEEN '2020-01-01' AND '2022-12-31';

--Menampilkan projek yang berlangsung antara tanggal tertentu
SELECT nama_projek, tanggal_mulai, tanggal_selesai
FROM projek
WHERE tanggal_mulai BETWEEN '2023-01-01' AND '2023-03-31';

--Mencari pekerja dengan gaji antara 7 juta – 12 juta
SELECT nama_pekerja, gaji
FROM pekerja
WHERE gaji BETWEEN 7000000 AND 12000000;

--Mengabungkan WHERE and BETWEEN

SELECT nama_projek, tanggal_mulai
FROM projek
WHERE id_pekerja = 1
  AND tanggal_mulai BETWEEN '2023-01-01' AND '2023-06-30';
  

SELECT p.nama_pekerja, p.gaji, k.nama_pekerjaan
FROM pekerja p
JOIN pekerjaan k ON p.id_pekerjaan = k.id_pekerjaan
WHERE k.nama_pekerjaan = 'Project Manager'
  AND p.gaji BETWEEN 12000000 AND 16000000;

