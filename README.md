# IcraTakipDB — İcra Takip İlişkisel Veritabanı

Hukuk bürolarının ve icra takip ekiplerinin yürüttüğü icra dosyalarını, tarafları (alacaklı, borçlu, avukat), icra dairelerini, hukuki işlemleri ve tahsilat/masraf hareketlerini **MySQL 8.0** üzerinde **3NF ilişkisel veritabanı** mimarisiyle yöneten veritabanı projesidir.

## Amaç
Dağınık tablo ve listelerde tutulan icra takip kayıtlarını tek bir ilişkisel veritabanı altında toplayarak veri tekrarını önlemek, motor düzeyinde veri bütünlüğü (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT`) sağlamak ve raporlama sorgularını hızlı biçimde çalıştırmaktır.

## Varlık İlişki (ER) Diyagramı

![IcraTakipDB Varlık İlişki Diyagramı](https://raw.githubusercontent.com/mustafacanBABA/IcraTakipDB/33429ba7c3f77f20f6112d81303112d81d95e6c4/erdiyagram/ER%20diyagram%C4%B1%20%281%29.png)

## Veritabanı Tablo Yapısı (6 Tablo — Tam 3NF)

| # | Tablo Adı | Birincil Anahtar (PK) | Yabancı Anahtar (FK) | Örnek Kayıt | Açıklama |
| :-: | :--- | :--- | :--- | :-: | :--- |
| 1 | `IcraDairesi` | `DaireID` | — | 5 | İcra dairelerinin adı ve şehri |
| 2 | `Taraf` | `TarafID` | — | 10 | Alacaklı, borçlu ve avukat bilgileri |
| 3 | `IcraDosya` | `DosyaID` | `DaireID` | 8 | Merkez icra dosya kayıtları, alacak tutarı ve durumu |
| 4 | `DosyaTaraf` | `(DosyaID, TarafID)` | `DosyaID`, `TarafID` | 15 | Dosya–Taraf çoka-çok (M–N) ilişki ve `Rol` tablosu |
| 5 | `DosyaIslem` | `IslemID` | `DosyaID` | 10 | Ödeme emri, tebligat ve haciz işlem geçmişi |
| 6 | `FinansHareket` | `HareketID` | `DosyaID` | 10 | Tahsilat, masraf ve harç hareketleri |

## Klasör Yapısı

```text
IcraTakipDB/
├── README.md
├── IcraTakipDB/
│   └── IcraTakipDB.sql                 # Tek parça tam kurulum, düzenleme ve rapor sorguları (1–26)
└── SQL Sorguları/
    ├── 1. Veritabanı Oluşturma.sql ... 8. Örnek Verileri Ekleme.sql
    ├── 9. Sütun Ekleme ve Silme.sql ... 12. Geçici Tablo Oluşturma Ad Değiştirme ve Silme.sql
    ├── 13. WHERE ve AND ile Koşullu Filtreleme.sql ... 26. FULL OUTER JOIN UNION ile Tüm Kayıtları Birleştirme.sql
    └── 27. Hata Testi Foreign Key 1452.sql ... 29. Hata Testi Not Null 1048.sql
```

## Kurulum ve Çalıştırma (MySQL 8.0 / MySQL Workbench)

**Tek seferde çalıştırma:** `IcraTakipDB/IcraTakipDB.sql` dosyasını çalıştırarak veritabanı kurulumunu, 58 örnek kaydı, geri alınabilir düzenleme testlerini ve 14 rapor sorgusunu sırayla tek hamlede çalıştırabilirsiniz.

**Adım adım çalıştırma (`SQL Sorguları/`):**
1. `1` – `8` numaralı dosyaları sırasıyla çalıştırarak veritabanını, 6 tabloyu ve 58 örnek kaydı oluşturun.
2. `9` – `12` numaralı geri alınabilir yapı/veri düzenleme testlerini çalıştırın (6 tablo ve veriler bozulmaz).
3. `13` – `26` numaralı rapor sorgularını tek tek çalıştırın.
4. `27` – `29` numaralı hata testleriyle `ERROR 1452` (Foreign Key), `ERROR 1062` (Unique) ve `ERROR 1048` (Not Null) kısıtlamalarının veriyi koruduğunu doğrulayın.
