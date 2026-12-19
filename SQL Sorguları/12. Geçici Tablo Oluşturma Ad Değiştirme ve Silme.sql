-- Gecici tablo olusturma, adini degistirme ve silme
CREATE TABLE GeciciNot
(
    NotID INT PRIMARY KEY,
    Aciklama VARCHAR(100)
);

RENAME TABLE GeciciNot TO GeciciArsivNot;
DROP TABLE GeciciArsivNot;
