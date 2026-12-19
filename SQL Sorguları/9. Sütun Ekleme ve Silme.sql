-- Tabloya yeni sutun ekleme ve geri silme
ALTER TABLE IcraDosya ADD TakipTuru VARCHAR(40);
ALTER TABLE IcraDosya DROP COLUMN TakipTuru;
