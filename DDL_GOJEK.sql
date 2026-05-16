CREATE DATABASE SentimenGojek;
USE SentimenGojek;

CREATE TABLE pengguna (
    id_pengguna INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(100) NOT NULL
);

CREATE TABLE versi_aplikasi (
    id_versi INT IDENTITY(1,1) PRIMARY KEY,
    nama_versi VARCHAR(50) NOT NULL
);

CREATE TABLE ulasan_mentah (
    id_ulasan INT IDENTITY(1,1) PRIMARY KEY,
    tanggal_ulasan DATE,
    skor_rating INT,
    isi_ulasan VARCHAR(MAX),
    id_pengguna INT,
    id_versi INT,
    CONSTRAINT fk_ulasan_pengguna FOREIGN KEY (id_pengguna)
        REFERENCES pengguna(id_pengguna),
    CONSTRAINT fk_ulasan_versi FOREIGN KEY (id_versi)
        REFERENCES versi_aplikasi(id_versi)
);

CREATE TABLE preprocessing (
    id_prep INT IDENTITY(1,1) PRIMARY KEY,
    teks_clean VARCHAR(MAX),
    teks_token VARCHAR(MAX),
    teks_stemmed VARCHAR(MAX),
    id_ulasan INT,
    CONSTRAINT fk_prep_ulasan FOREIGN KEY (id_ulasan)
        REFERENCES ulasan_mentah(id_ulasan)
);

CREATE TABLE aspek_layanan (
    id_aspek INT IDENTITY(1,1) PRIMARY KEY,
    nama_aspek VARCHAR(100) NOT NULL
);

CREATE TABLE analisis_sentimen (
    id_sentimen INT IDENTITY(1,1) PRIMARY KEY,
    label_sentimen VARCHAR(50),
    skor_probabilitas DECIMAL(5,4),
    id_aspek INT,
    id_ulasan INT,
    CONSTRAINT fk_sentimen_aspek FOREIGN KEY (id_aspek)
        REFERENCES aspek_layanan(id_aspek),
    CONSTRAINT fk_sentimen_ulasan FOREIGN KEY (id_ulasan)
        REFERENCES ulasan_mentah(id_ulasan)
);
