-- Dosyada yapilan hukuki islemler tablosunu olusturma
CREATE TABLE DosyaIslem
(
    IslemID INT PRIMARY KEY,
    DosyaID INT NOT NULL,
    IslemTuru VARCHAR(50) NOT NULL,
    IslemTarihi DATE NOT NULL,
    Aciklama VARCHAR(200),
    FOREIGN KEY (DosyaID) REFERENCES IcraDosya(DosyaID)
);
