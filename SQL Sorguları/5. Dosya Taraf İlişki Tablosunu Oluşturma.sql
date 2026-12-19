-- Dosya ve taraf arasi iliski tablosunu olusturma
CREATE TABLE DosyaTaraf
(
    DosyaID INT NOT NULL,
    TarafID INT NOT NULL,
    Rol VARCHAR(30) NOT NULL,
    PRIMARY KEY (DosyaID, TarafID),
    FOREIGN KEY (DosyaID) REFERENCES IcraDosya(DosyaID),
    FOREIGN KEY (TarafID) REFERENCES Taraf(TarafID)
);
