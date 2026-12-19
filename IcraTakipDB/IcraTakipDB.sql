CREATE DATABASE IcraTakipDB;
USE IcraTakipDB;

CREATE TABLE IcraDairesi
(
    DaireID INT PRIMARY KEY,
    DaireAdi VARCHAR(100) NOT NULL UNIQUE,
    Sehir VARCHAR(50) NOT NULL
);

CREATE TABLE Taraf
(
    TarafID INT PRIMARY KEY,
    AdSoyad VARCHAR(100) NOT NULL,
    TCVergiNo VARCHAR(11) NOT NULL UNIQUE,
    Telefon VARCHAR(20)
);

CREATE TABLE IcraDosya
(
    DosyaID INT PRIMARY KEY,
    EsasNo VARCHAR(20) NOT NULL UNIQUE,
    DaireID INT,
    AcilisTarihi DATE NOT NULL,
    ToplamAlacak DECIMAL(12,2) NOT NULL,
    Durum VARCHAR(30) NOT NULL DEFAULT 'Acik',
    FOREIGN KEY (DaireID) REFERENCES IcraDairesi(DaireID)
);

CREATE TABLE DosyaTaraf
(
    DosyaID INT NOT NULL,
    TarafID INT NOT NULL,
    Rol VARCHAR(30) NOT NULL,
    PRIMARY KEY (DosyaID, TarafID),
    FOREIGN KEY (DosyaID) REFERENCES IcraDosya(DosyaID),
    FOREIGN KEY (TarafID) REFERENCES Taraf(TarafID)
);

CREATE TABLE DosyaIslem
(
    IslemID INT PRIMARY KEY,
    DosyaID INT NOT NULL,
    IslemTuru VARCHAR(50) NOT NULL,
    IslemTarihi DATE NOT NULL,
    Aciklama VARCHAR(200),
    FOREIGN KEY (DosyaID) REFERENCES IcraDosya(DosyaID)
);

CREATE TABLE FinansHareket
(
    HareketID INT PRIMARY KEY,
    DosyaID INT NOT NULL,
    HareketTuru VARCHAR(30) NOT NULL,
    Tutar DECIMAL(12,2) NOT NULL,
    HareketTarihi DATE NOT NULL,
    FOREIGN KEY (DosyaID) REFERENCES IcraDosya(DosyaID)
);

INSERT INTO IcraDairesi (DaireID, DaireAdi, Sehir) VALUES
(1, 'Istanbul 4. Icra Dairesi', 'Istanbul'),
(2, 'Ankara 2. Icra Dairesi', 'Ankara'),
(3, 'Izmir 7. Icra Dairesi', 'Izmir'),
(4, 'Bursa 1. Icra Dairesi', 'Bursa'),
(5, 'Antalya 3. Icra Dairesi', 'Antalya');

INSERT INTO Taraf (TarafID, AdSoyad, TCVergiNo, Telefon) VALUES
(101, 'Omur Tirgil', '11111111101', '05321112233'),
(102, 'Mustafacan Baba', '11111111102', '05332223344'),
(103, 'Av. Zeynep Demir', '11111111103', '05343334455'),
(104, 'Yildiz Lojistik Ltd', '9001234567', '02124445566'),
(105, 'Fatma Sahin', '11111111105', '05355556677'),
(106, 'Caner Ozturk', '11111111106', NULL),
(107, 'Selin Arslan', '11111111107', '05367778899'),
(108, 'Ahmet Kaya', '11111111108', '05378889900'),
(109, 'Av. Hakan Yilmaz', '11111111109', '05389990011'),
(110, 'Aslihan Aydin', '11111111110', '05391112233');

INSERT INTO IcraDosya (DosyaID, EsasNo, DaireID, AcilisTarihi, ToplamAlacak, Durum) VALUES
(1001, '2026/101', 1, '2026-01-15', 150000.00, 'Acik'),
(1002, '2026/102', 1, '2026-02-10', 45000.00, 'Hacizde'),
(1003, '2026/205', 2, '2026-03-05', 320000.00, 'Acik'),
(1004, '2026/310', 3, '2026-04-20', 85000.00, 'Kapali'),
(1005, '2026/412', 2, '2026-05-12', 60000.00, 'Acik'),
(1006, '2026/500', NULL, '2026-06-01', 25000.00, 'Acik'),
(1007, '2026/615', 5, '2026-06-18', 195000.00, 'Hacizde'),
(1008, '2026/720', 1, '2026-07-04', 110000.00, 'Kapali');

INSERT INTO DosyaTaraf (DosyaID, TarafID, Rol) VALUES
(1001, 104, 'Alacakli'),
(1001, 101, 'Borclu'),
(1001, 103, 'Avukat'),
(1002, 104, 'Alacakli'),
(1002, 102, 'Borclu'),
(1003, 101, 'Alacakli'),
(1003, 105, 'Borclu'),
(1003, 103, 'Avukat'),
(1004, 104, 'Alacakli'),
(1004, 106, 'Borclu'),
(1005, 102, 'Alacakli'),
(1005, 108, 'Borclu'),
(1007, 110, 'Alacakli'),
(1007, 108, 'Borclu'),
(1007, 109, 'Avukat');

INSERT INTO DosyaIslem (IslemID, DosyaID, IslemTuru, IslemTarihi, Aciklama) VALUES
(1, 1001, 'Odeme Emri', '2026-01-16', 'Borcluya odeme emri gonderildi'),
(2, 1001, 'Tebligat', '2026-01-25', 'Tebligat teslim alindi'),
(3, 1002, 'Odeme Emri', '2026-02-11', 'Odeme emri duzenlendi'),
(4, 1002, 'Haciz', '2026-03-01', 'Banka hesaplarina bloke konuldu'),
(5, 1003, 'Odeme Emri', '2026-03-06', 'Yuksek tutarli dosya acildi'),
(6, 1003, 'Haciz', '2026-04-10', 'Arac uzerine haciz islendi'),
(7, 1004, 'Tebligat', '2026-04-22', 'Tebligat ulasti'),
(8, 1007, 'Odeme Emri', '2026-06-20', 'Odeme emri teblige cikarildi'),
(9, 1007, 'Haciz', '2026-07-02', 'Tasinmaz uzerine haciz serhi konuldu'),
(10, 1008, 'Kapanis', '2026-07-15', 'Borc odendigi icin dosya kapatildi');

INSERT INTO FinansHareket (HareketID, DosyaID, HareketTuru, Tutar, HareketTarihi) VALUES
(1, 1001, 'Harc', 2500.00, '2026-01-15'),
(2, 1001, 'Tahsilat', 50000.00, '2026-02-20'),
(3, 1001, 'Tahsilat', 30000.00, '2026-03-25'),
(4, 1002, 'Masraf', 1200.00, '2026-02-10'),
(5, 1002, 'Tahsilat', 15000.00, '2026-03-15'),
(6, 1003, 'Harc', 4800.00, '2026-03-05'),
(7, 1003, 'Tahsilat', 120000.00, '2026-05-01'),
(8, 1004, 'Tahsilat', 85000.00, '2026-05-10'),
(9, 1007, 'Masraf', 3400.00, '2026-06-22'),
(10, 1008, 'Tahsilat', 110000.00, '2026-07-14');

ALTER TABLE IcraDosya ADD TakipTuru VARCHAR(40);
ALTER TABLE IcraDosya DROP COLUMN TakipTuru;

UPDATE IcraDosya SET Durum = 'Hacizde' WHERE DosyaID = 1005;
UPDATE IcraDosya SET Durum = 'Acik' WHERE DosyaID = 1005;

INSERT INTO IcraDairesi (DaireID, DaireAdi, Sehir)
VALUES (99, 'Yildirim 1. Icra Dairesi', 'Bursa');

DELETE FROM IcraDairesi WHERE DaireID = 99;

CREATE TABLE GeciciNot
(
    NotID INT PRIMARY KEY,
    Aciklama VARCHAR(100)
);

RENAME TABLE GeciciNot TO GeciciArsivNot;
DROP TABLE GeciciArsivNot;

SELECT *
FROM IcraDosya
WHERE Durum = 'Acik' AND ToplamAlacak > 50000;

SELECT EsasNo, ToplamAlacak, Durum
FROM IcraDosya
WHERE (ToplamAlacak < 100000 OR Durum = 'Hacizde')
  AND Durum != 'Kapali';

SELECT EsasNo, ToplamAlacak, Durum
FROM IcraDosya
ORDER BY ToplamAlacak ASC;

SELECT COUNT(*) AS Toplam_Dosya,
       SUM(ToplamAlacak) AS Genel_Toplam_Alacak,
       AVG(ToplamAlacak) AS Ortalama_Alacak,
       MIN(ToplamAlacak) AS En_Dusuk_Alacak,
       MAX(ToplamAlacak) AS En_Yuksek_Alacak
FROM IcraDosya;

SELECT EsasNo,
       ToplamAlacak,
       (ToplamAlacak * 0.10) AS Vekalet_Ucreti,
       (ToplamAlacak * 1.20) AS Faizli_Toplam
FROM IcraDosya
WHERE Durum = 'Acik';

SELECT EsasNo, ToplamAlacak, Durum
FROM IcraDosya
WHERE (ToplamAlacak BETWEEN 50000 AND 200000)
  AND Durum IN ('Acik', 'Hacizde')
ORDER BY ToplamAlacak DESC
LIMIT 3;

SELECT DosyaID,
       COUNT(*) AS Hareket_Sayisi,
       SUM(Tutar) AS Toplam_Tutar
FROM FinansHareket
GROUP BY DosyaID
HAVING COUNT(*) > 1;

SELECT DISTINCT Durum
FROM IcraDosya;

SELECT TarafID, AdSoyad
FROM Taraf
WHERE AdSoyad LIKE 'A%' OR AdSoyad LIKE '%a';

SELECT TarafID, AdSoyad
FROM Taraf
WHERE (AdSoyad LIKE '%an%' OR AdSoyad LIKE '_a%')
  AND AdSoyad NOT LIKE 'Av.%';

SELECT IcraDosya.EsasNo,
       IcraDosya.ToplamAlacak,
       IcraDosya.Durum,
       IcraDairesi.DaireAdi,
       IcraDairesi.Sehir
FROM IcraDosya
INNER JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;

SELECT IcraDosya.EsasNo,
       IcraDosya.ToplamAlacak,
       IcraDosya.Durum,
       IcraDairesi.DaireAdi,
       IcraDairesi.Sehir
FROM IcraDosya
LEFT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;

SELECT IcraDosya.EsasNo,
       IcraDosya.ToplamAlacak,
       IcraDairesi.DaireAdi,
       IcraDairesi.Sehir
FROM IcraDosya
RIGHT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;

SELECT IcraDosya.EsasNo, IcraDosya.ToplamAlacak, IcraDairesi.DaireAdi, IcraDairesi.Sehir
FROM IcraDosya
LEFT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID
UNION
SELECT IcraDosya.EsasNo, IcraDosya.ToplamAlacak, IcraDairesi.DaireAdi, IcraDairesi.Sehir
FROM IcraDosya
RIGHT JOIN IcraDairesi ON IcraDosya.DaireID = IcraDairesi.DaireID;
