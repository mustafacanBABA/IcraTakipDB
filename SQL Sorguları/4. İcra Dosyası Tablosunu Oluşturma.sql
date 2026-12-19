-- Icra dosyalari tablosunu olusturma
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
