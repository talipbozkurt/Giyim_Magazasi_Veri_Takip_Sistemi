# 👗 Giyim Mağazası Veri Takip Sistemi

## 📋 Proje Hakkında

Bu proje, yerel bir giyim mağazasının **stok, satış, müşteri, personel, tedarikçi** gibi verileri ile birlikte temel iş süreçlerini takip edebilmeleri için tasarlanmış bir **veritabanı yönetim sistemidir**.

**Microsoft SQL Server 2022** kullanılarak geliştirilmiştir. Veri ile alakalı süreçlerin yönetilmesine ve veriye dayalı karar alınmasına imkan sağlar. Hangi ürünlerin daha çok satıldığı, performansı yüksek personeller, en çok tercih edilen bedenler gibi sorgular mağazanın verimliliğine katkı sağlayacaktır.

Proje, yerel giyim mağazasının dijital dönüşümüne katkı sağlayarak, rekabet avantajı kazanmalarına yardımcı olmayı amaçlamaktadır.

---

## ⚠️ Problem Tanımı

Giyim mağazaları genellikle **manuel stok takibi** ve **Excel tabanlı satış kayıtları** ile çalışmaktadır. Bu durum:

- Stok fazlası ve stok yetersizliği gibi problemlerin oluşmasına
- Müşteri tercihlerinin ve verilerinin bilinmemesine
- Personel performansının analiz edilememesine
- Muhasebenin ödeme ve gelir-gider raporlarında tutarsızlıklar oluşmasına
- Müşteri tercihlerinin analiz edilememesine
- Stok sayımı gibi aktivitelerle zaman kaybedilmesine
- Rakip mağazaların veriyle strateji geliştirerek pazar payınızı azaltmasına
- Vergi beyan dönemlerinde eksik veya hatalı beyan verilmesine

yol açmaktadır.

---

## 🗄️ Veritabanı Tasarımı

### Genel Yapı

Veritabanı **11 adet tablodan** oluşmaktadır ve **3. Normal Form (3NF)** düzeyinde normalleştirme yapılmıştır.

### Önemli Tasarım Özellikleri

| Özellik | Açıklama |
|---------|----------|
| `IDENTITY` | Otomatik ID artışı |
| `CHECK` kısıtlamaları | Veri doğruluğu kontrolü |
| `FOREIGN KEY` ilişkileri | Referans bütünlüğü |
| `DECIMAL(10,2)` | Finansal verilerin doğru saklanması |

---

## 🏗️ Tablo Tasarım Kararları

### Ürün ve ÜrünStok Tablosu Ayrımı

Ürün ve ÜrünStok tablolarının ayrılmasının nedenleri:

- **Single Responsibility Principle:** Her tablonun tek bir sorumluluğu olmalıdır.
- Ürün bilgileri değişse bile stok geçmişinin korunması sağlanmalıdır.
- Stok bilgisi sık güncellendiğinden dolayı tek tabloda olması daha performanslı olacaktır.

### Müşteri ve MüşteriAdres Tablosu Ayrımı

- **Normalizasyon Prensiplerine** uyulmaktadır.
- Bir müşterinin birden fazla adres bilgisi (ev, iş) eklenmesi sağlanmaktadır.
- Müşteri tablosu daha stabil kalmaktadır.

### Satış, SatışDetay ve Ödeme Tablosu Ayrımı

- **Veri Normalizasyonu:** Veri tekrarını azaltmak ve veri tutarlılığını sağlamak
- **İşlevsellik:** Farklı işlevlerin ayrı yapılarda modellenmesi
- **Çoktan-Çoğa İlişki:** Bir satışta birden fazla ürünün eklenmesi
- **Güncellenebilirlik:** Bir ürünün fiyatı değişirse, tüm satış kayıtlarında güncelleme yapmaya gerek duyulmasının engellenmesi

---

## 📥 Veri Ekleme (INSERT)

### Ürün Verileri

Alt sorgular kullanılarak her ürün adına karşılık gelen `UrunID` dinamik olarak belirlenmektedir. Bu yöntem sayesinde, `UrunID`'ler sabit yazılmadan otomatik olarak çekilir; böylece **veri bütünlüğü** korunur ve olası manuel hatalar azaltılmış olur.

### Müşteri Adres Verileri

Tabloya veri ekleme işlemi, müşteri isimleri kullanılarak `Musteri` tablosundan ilgili `MusteriID` değerlerinin dinamik olarak çekilmesi ile gerçekleştirilmektedir. Bu yaklaşım, `INSERT INTO ... SELECT` yapısı kullanılarak yapılmıştır ve böylece veri eklenirken **referans bütünlüğü** korunmuştur.

`Musteri` tablosundaki müşterilerin isimlerine göre ilgili `MusteriID` değerlerine erişmek için tablo takma adı (alias) olarak `m` kullanılmıştır. Bu, sorgunun okunabilirliğini artırmak ve tekrar eden tablo isimlerini kısaltmak amacıyla tercih edilmektedir.

### Satış ve Ödeme Verileri

- Alt sorgularla ürün kimliklerinin dinamik olarak alınması
- Satış detayları ilgili ürünlerle ilişkilendirilmesi
- Veri bütünlüğünün sağlanması amacıyla doğrudan `Urun` tablosundan referans kullanılması
- Alt sorgularla satış tablosundan toplam tutarın dinamik çekilmesi
- Ödeme tablosuna satış bazlı veri eklenmesi
- Veri tutarlılığı için satış ve ödeme arasındaki ilişki referanslandırılması

---

## 🔍 Sorgular

Veritabanının işlevleri **yirmi farklı sorgu** ile test edilmiştir ve işletme zekası açısından önemli bulgular elde edilmiştir.

---

## ✏️ Veri Güncelleme (UPDATE)

Veritabanındaki mevcut kayıtların güncellenmesi desteklenmektedir.

---

## 🗑️ Veri Silme (DELETE)

- Eğer silinecek verinin başka tablolarla ilişkisi (bağımlılık) varsa **önce o ilişkiler silinmelidir**.
- Sonra veri silinmeye müsait hale gelmektedir.

---

## 📊 Sonuçlar

Bu çalışmada geliştirilen giyim mağazası veri takip sistemi, modern perakende sektörünün karmaşık veri yönetimi ihtiyaçlarına kapsamlı bir çözüm sunmaktadır.

Sistem, tedarikçilerden müşterilere kadar tüm iş süreçlerini kapsayan ilişkisel bir veritabanı yapısı ile tasarlanmıştır. **On bir ana tablo** üzerinden kurulan bu yapı; ürün yönetimi, stok takibi, satış süreçleri, müşteri ilişkileri ve personel performansı gibi kritik iş alanlarını etkin bir şekilde yönetmeyi mümkün kılmaktadır.

En çok satılan ürünler, kategori bazlı performans analizleri, müşteri harcama alışkanlıkları ve personel performans değerlendirmeleri gibi kritik veriler sistematik olarak raporlanabilmektedir. Bu analitik yetenekler, yöneticilerin **veri odaklı kararlar** almasını desteklemekte ve operasyonel verimliliği artırmaktadır.

---

## 🛠️ Kullanılan Teknolojiler

- **Veritabanı:** Microsoft SQL Server 2022
- **Normalleştirme:** 3NF (Üçüncü Normal Form)

---

## 📄 Lisans

Bu proje eğitim amaçlı geliştirilmiştir.
