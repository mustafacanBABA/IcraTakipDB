-- Taraf (alacakli, borclu, avukat) tablosunu olusturma
CREATE TABLE Taraf
(
    TarafID INT PRIMARY KEY,
    AdSoyad VARCHAR(100) NOT NULL,
    TCVergiNo VARCHAR(11) NOT NULL UNIQUE,
    Telefon VARCHAR(20)
);
