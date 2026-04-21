
CREATE DATABASE kutuphane;

CREATE TABLE ogrenci(
    id SERIAL PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    bolum VARCHAR(100),
    kayit_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE gorevli(
    id SERIAL PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    pozisyon VARCHAR(50),
    ise_baslama_tarihi DATE
);


CREATE TABLE kitap(
    id SERIAL PRIMARY KEY,
    ad VARCHAR(100) NOT NULL,
    yazar VARCHAR(100),
    yayinevi VARCHAR(100),
    yil INT,
    stok INT DEFAULT 1
);


CREATE TABLE odunc(
    id SERIAL PRIMARY KEY,
    ogrenci_id INT NOT NULL,
    kitap_id INT NOT NULL,
    alis_tarihi DATE DEFAULT CURRENT_DATE,
    teslim_tarihi DATE,
    FOREIGN KEY (ogrenci_id) REFERENCES ogrenci(id),
    FOREIGN KEY (kitap_id) REFERENCES kitap(id)
);


CREATE TABLE iade(
    id SERIAL PRIMARY KEY,
    odunc_id INT UNIQUE,
    iade_tarihi DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (odunc_id) REFERENCES odunc(id)
);


CREATE TABLE ceza(
    id SERIAL PRIMARY KEY,
    ogrenci_id INT,
    miktar DECIMAL(6,2),
    neden VARCHAR(200),
    FOREIGN KEY (ogrenci_id) REFERENCES ogrenci(id)
);


INSERT INTO ogrenci(ad, soyad, email, bolum) VALUES
('Ali','Yilmaz','ali@gmail.com','Bilgisayar'),
('Ayse','Kara','ayse@gmail.com','Elektrik'),
('Mehmet','Demir','mehmet@gmail.com','Makine'),
('Zeynep','Celik','zeynep@gmail.com','Tip'),
('Can','Aydin','can@gmail.com','Matematik');


INSERT INTO gorevli(ad, soyad, pozisyon, ise_baslama_tarihi) VALUES
('Ahmet','Kaya','Memur','2020-01-01'),
('Fatma','Yildiz','Mudür','2018-05-10'),
('Kemal','Arslan','Gorevli','2019-07-20'),
('Elif','Sahin','Memur','2021-03-15'),
('Burak','Tas','Teknik','2022-06-01');


INSERT INTO kitap(ad, yazar, yayinevi, yil, stok) VALUES
('Suç ve Ceza','Dostoyevski','Is Bankasi',1866,3),
('1984','George Orwell','Can',1949,5),
('Simyaci','Paulo Coelho','Can',1988,4),
('Sefiller','Victor Hugo','Is Bankasi',1862,2),
('Tutunamayanlar','Oguz Atay','Iletisim',1971,3);


INSERT INTO odunc(ogrenci_id, kitap_id, teslim_tarihi) VALUES
(1,1,'2026-05-01'),
(2,2,'2026-05-03'),
(3,3,'2026-05-05'),
(4,4,'2026-05-06'),
(5,5,'2026-05-07');

INSERT INTO iade(odunc_id, iade_tarihi) VALUES
(1,'2026-05-01'),
(2,'2026-05-04'),
(3,'2026-05-06'),
(4,'2026-05-07'),
(5,'2026-05-08');


INSERT INTO ceza(ogrenci_id, miktar, neden) VALUES
(1,10.50,'Gec iade'),
(2,5.00,'Hasarli kitap'),
(3,7.25,'Gec iade'),
(4,3.00,'Kayip sayfa'),
(5,12.00,'Gec iade');


UPDATE ogrenci SET bolum='Yazilim' WHERE id=1;
UPDATE kitap SET stok=10 WHERE id=2;
UPDATE gorevli SET pozisyon='Mudür' WHERE id=1;
UPDATE ceza SET miktar=15 WHERE id=5;
UPDATE odunc SET teslim_tarihi='2026-05-10' WHERE id=3;


DELETE FROM ceza WHERE id=4;
DELETE FROM iade WHERE id=5;
DELETE FROM odunc WHERE id=5;
DELETE FROM kitap WHERE id=5;
DELETE FROM ogrenci WHERE id=5;


SELECT * FROM ogrenci;
SELECT * FROM kitap;
SELECT * FROM odunc;
SELECT * FROM ceza;

-- JOIN ORNEK
SELECT o.ad, o.soyad, k.ad AS kitap_adi
FROM odunc od
JOIN ogrenci o ON od.ogrenci_id = o.id
JOIN kitap k ON od.kitap_id = k.id;

-- AGGREGATE
SELECT COUNT(*) FROM kitap;
SELECT AVG(miktar) FROM ceza;
SELECT MAX(stok) FROM kitap;