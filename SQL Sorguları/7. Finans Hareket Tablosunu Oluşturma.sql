-- Tahsilat, masraf ve harc hareketleri tablosunu olusturma
CREATE TABLE FinansHareket
(
    HareketID INT PRIMARY KEY,
    DosyaID INT NOT NULL,
    HareketTuru VARCHAR(30) NOT NULL,
    Tutar DECIMAL(12,2) NOT NULL,
    HareketTarihi DATE NOT NULL,
    FOREIGN KEY (DosyaID) REFERENCES IcraDosya(DosyaID)
);
