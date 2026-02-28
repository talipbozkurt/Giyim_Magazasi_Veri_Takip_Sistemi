create database Giyim_Magazasi_Veri_Takip
use Giyim_Magazasi_Veri_Takip
go


--TABLOLARI OLUÞTURMA

--Tedarikci Tablosu
CREATE TABLE Tedarikci (
   
    Ad VARCHAR(100) NOT NULL, TedarikciID INT PRIMARY KEY IDENTITY(1000,1),
    Telefon VARCHAR(15),
    Adres VARCHAR(200) NOT NULL
);


-- Kategori Tablosu
CREATE TABLE Kategori (
    KategoriID INT PRIMARY KEY IDENTITY(2000,1),
    KategoriAdi VARCHAR(50) NOT NULL,
    Aciklama VARCHAR(200)
);


-- Ürün Tablosu
CREATE TABLE Urun (
    UrunID INT PRIMARY KEY IDENTITY(3000,1),
    UrunAdi VARCHAR(100) NOT NULL,
    KategoriID INT NOT NULL,
    TedarikciID INT NOT NULL,
    Beden VARCHAR(10),
    Renk VARCHAR(20),
    Fiyat DECIMAL(10,2) NOT NULL CHECK (Fiyat >= 0),
    FOREIGN KEY (TedarikciID) REFERENCES Tedarikci(TedarikciID),
    FOREIGN KEY (KategoriID) REFERENCES Kategori(KategoriID)
);



--Ürün Stok Ýliþki Tablosu
CREATE TABLE UrunStok (
    UrunID INT,
	UrunAd VARCHAR(250) NOT NULL,
    StokMiktari INT NOT NULL CHECK (StokMiktari >= 0),
    PRIMARY KEY (UrunID),
    FOREIGN KEY (UrunID) REFERENCES Urun(UrunID)
    );



--Müþteri Tablosu
CREATE TABLE Musteri (
    MusteriID INT PRIMARY KEY IDENTITY(5000,1),
    Isim VARCHAR(100) NOT NULL,
    Telefon VARCHAR(15),
    Email VARCHAR(100)
);


-- Müþteri Adres Tablosu
CREATE TABLE MusteriAdres (
    AdresID INT PRIMARY KEY IDENTITY(6000,1),
	AdresAdý VARCHAR(250) NOT NULL,
    MusteriID INT NOT NULL,
    Adres VARCHAR(200) NOT NULL,
    Sehir VARCHAR(50) NOT NULL,
    PostaKodu VARCHAR(10),
    FOREIGN KEY (MusteriID) REFERENCES Musteri(MusteriID)
);



-- Personel Tablosu
CREATE TABLE Personel (
    PersonelID INT PRIMARY KEY IDENTITY(7000,1),
    Isim VARCHAR(100) NOT NULL,
    Pozisyon VARCHAR(50)
);



-- Satýþ Kanalý Tablosu
CREATE TABLE SatisKanal (
    SatisKanalID INT PRIMARY KEY IDENTITY(8000,1),
    KanalAdi VARCHAR(50) NOT NULL
);


-- Satýþ Tablosu
CREATE TABLE Satis (
    SatisID INT PRIMARY KEY IDENTITY(9000,1),
    MusteriID INT NOT NULL,
    PersonelID INT,
    SatisTarihi DATETIME NOT NULL,
    ToplamTutar DECIMAL(10,2) NOT NULL CHECK (ToplamTutar >= 0),
    SatisKanalID INT NOT NULL,
    FOREIGN KEY (MusteriID) REFERENCES Musteri(MusteriID),
    FOREIGN KEY (PersonelID) REFERENCES Personel(PersonelID),
    FOREIGN KEY (SatisKanalID) REFERENCES SatisKanal(SatisKanalID)
);


-- Satýþ Detay Tablosu
CREATE TABLE SatisDetay (
    SatisID INT,
    UrunID INT,
    Adet INT NOT NULL CHECK (Adet > 0),
    BirimFiyat DECIMAL(10,2) NOT NULL CHECK (BirimFiyat >= 0),
    PRIMARY KEY (SatisID, UrunID),
    FOREIGN KEY (SatisID) REFERENCES Satis(SatisID),
    FOREIGN KEY (UrunID) REFERENCES Urun(UrunID)
);


-- Ödeme Tablosu
CREATE TABLE Odeme (
    OdemeID INT PRIMARY KEY IDENTITY(11000,1),
    SatisID INT NOT NULL,
    OdemeTuru VARCHAR(20) NOT NULL,
    Tutar DECIMAL(10,2) NOT NULL CHECK (Tutar >= 0),
    OdemeTarihi DATETIME NOT NULL,
    FOREIGN KEY (SatisID) REFERENCES Satis(SatisID)
);



--VERÝ EKLEME

--Personel Tablosuna Veri Ekleme
INSERT INTO Personel (Isim, Pozisyon)
VALUES
('Ebru Tekin', 'Maðaza Müdürü'),
('Oðuzhan Balcý', 'Satýþ Müdür Yardýmcýsý'),
('Sýla Yücel', 'Kasiyer'),
('Tolga Kara', 'Stok Kontrol Uzmaný'),
('Nazlý Çetin', 'Satýþ Danýþmaný'),
('Kerem Yýldýrým', 'Görsel Düzenleme Sorumlusu'),
('Ýrem Aktaþ', 'Satýþ Danýþmaný'),
('Volkan Þenol', 'Depo Yöneticisi'),
('Dilara Önder', 'Müþteri Ýliþkileri Uzmaný'),
('Barýþ Erkan', 'Satýþ Danýþmaný'),
('Melis Gökçe', 'Kasiyer'),
('Alper Demirci', 'Satýþ Danýþmaný'),
('Ceyda Aydýn', 'Temizlik Görevlisi'),
('Koray Þahin', 'Muhasebe Uzmaný'),
('Ece Ünal', 'Güvenlik Görevlisi'),
('Utku Öztürk', 'Satýþ Danýþmaný'),
('Pelin Korkmaz', 'ÝK Uzmaný'),
('Serkan Aygün', 'Satýþ Danýþmaný'),
('Gizem Altun', 'Bakým Teknisyeni'),
('Yiðitcan Boz', 'Satýþ Danýþmaný');


--Tedarikci Tablosuna Veri EKleme
INSERT INTO Tedarikci (Ad, Telefon, Adres)
VALUES 
    ('ModaTekstil', '02121234567', 'Ýstanbul, Merter'),
    ('ÇiçekTekstil', '02121234562', 'Ýstanbul, Kapalýçarþý'),
    ('BahoTekstil', '02121234569', 'Ýstanbul, Pendik'),
    ('BeyazTekstil', '02121234570', 'Ýstanbul, Merter'),
    ('KýrmýzýTekstil', '02121234571', 'Aðrý, Doðubeyazýt'),
    ('KardeþlerTekstil', '02121234572', 'Aðrý, Doðubeyazýt'),
    ('DoðuþTekstil', '02121234573', 'Denizli, Merkez'),
    ('ModanýnAdresi', '02121234574', 'Ýstanbul, Merter'),
    ('BrandWholesale', '02121234575', 'Ýstanbul, Merter'),
    ('ByOmer', '02121234576', 'Ýzmir, Karabaðlar'),
    ('KeseTekstil', '02121234577', 'Ýzmir, Kemeraltý'),
    ('Aytenler', '02121234578', 'Ýzmir, Kemeraltý'),
    ('KralTekstil', '02121234579', 'Ýzmir, Karabaðlar'),
    ('MandosiTekstil', '02121234580', 'Ýstanbul, Kapalýçarþý'),
    ('TenaTekstil', '02121234581', 'Ýzmir, Kemeraltý'),
    ('YegülTekstil', '02121234582', 'Gaziantep, Þahinbey'),
    ('BarýþTekstil', '02121234583', 'Ýzmir, Kemeraltý'),
    ('KoçTekstil', '02121234584', 'Balýkesir, Altýeylül'),
    ('DericioðullarýTekstil', '02121234585', 'Balýkesir, Merkez'),
	('MerterTekstil', '02121234586', 'Ýstanbul, Merter');


-- Kategori Tablosuna Veri Ekleme
INSERT INTO Kategori(KategoriAdi, Aciklama)
VALUES
    ('Tiþört', '%100 pamuklu, nefes alabilen, yumuþak dokulu, uzun ömürlü tiþörtler'),
    ('Pantolon', 'Esnek kumaþlý, yýpranmaya dayanýklý, rahat kesimli pantolon modelleri'),
    ('Ceket', 'Su geçirmez, rüzgar korumalý, þýk tasarýmlý ceket çeþitleri'),
    ('Þort', 'Hýzlý kuruyan, anti-bakteriyel, nefes alabilen þortlar'),
    ('Atlet', 'Bambu kumaþlý, koku yapmayan, teri emen atlet modelleri'),
    ('Kazak', 'Yünlü, yumuþak dokulu, soðuk havalarda sýcak tutan kazaklar'),
    ('Gömlek', 'Ütü gerektirmeyen, buruþmaz, kaliteli kumaþlý gömlekler'),
    ('Þapka', 'UV korumalý, ayarlanabilir baþlýklý, hafif þapkalar'),
    ('Çanta', 'Su geçirmez, çok bölmeli, ergonomik sýrt destekli çantalar'),
    ('Çorap', 'Bambu kumaþlý, koku yapmayan, antibakteriyel çoraplar'),
    ('Sweatshirt', 'Pamuklu, esnek yapýlý, uzun ömürlü sweatshirt modelleri'),
    ('Elbise', 'Kýsa kollu, pamuk kumaþ, kruvaze yaka, özel günlerde tercih edebilirsiniz'),
    ('Ayakkabý', 'Ortopedik taban desteði, suni deri iç taban materyali, stil sahibi adýmlar'),
    ('Kemer', 'Çelik kemer tokasý, deri materyal, uzun kullaným ömrü '),
    ('Mont', 'Su ve nem geçirmez yüzey, polarlý sýcak tutan iç astar');

	
--Musteri Tablosuna Veri Ekleme

INSERT INTO Musteri (Isim, Telefon, Email)
VALUES
('Ahmet Yýlmaz', '05551234567', 'ahmet.yilmaz@gmail.com'),
('Ayþe Demir', '05321234567', 'ayse.demir@hotmail.com'),
('Mehmet Kaya', '05431234567', 'mehmet.kaya@outlook.com.tr'),
('Fatma Þahin', '05521234567', 'fatma.sahin@gmail.com'),
('Mustafa Arslan', '05331234567', 'mustafa.arslan@hotmail.com'),
('Zeynep Koç', '05441234567', 'zeynep.koc@outlook.com.tr'),
('Emre Yýldýz', '05561234567', 'emre.yildiz@gmail.com'),
('Elif Aydýn', '05351234567', 'elif.aydin@hotmail.com'),
('Hüseyin Çelik', '05451234567', 'huseyin.celik@outlook.com.tr'),
('Seda Öztürk', '05571234567', 'seda.ozturk@gmail.com'),
('Burak Aksoy', '05361234567', 'burak.aksoy@hotmail.com'),
('Gamze Karaca', '05461234567', 'gamze.karaca@outlook.com.tr'),
('Onur Taþ', '05581234567', 'onur.tas@gmail.com'),
('Selin Yýlmaz', '05371234567', 'selin.yilmaz@hotmail.com'),
('Cem Þen', '05471234567', 'cem.sen@gmail.com'),
('Deniz Korkmaz', '05591234567', 'deniz.korkmaz@gmail.com'),
('Aslý Gündüz', '05381234567', 'asli.gunduz@hotmail.com'),
('Caner Atak', '05481234567', 'caner.atak@outlook.com.tr'),
('Pýnar Erdem', '05501234567', 'pinar.erdem@gmail.com'),
('Kaan Bulut', '05391234567', 'kaan.bulut@hotmail.com');





--Urun Tablosuna Veri Ekleme
INSERT INTO Urun (UrunAdi, KategoriID, TedarikciID, Beden, Renk, Fiyat)
VALUES 
  ('Beyaz Tiþört',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Tiþört'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'MerterTekstil'), 
  'M', 'Beyaz', 199.90),

  ('Siyah Tiþört', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Tiþört'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'ÇiçekTekstil'),
  'L', 'Siyah', 199.90),

  ('Kot Pantolon', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Pantolon'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'ModaTekstil'),
  'L', 'Mavi', 399.90),

  ('Kumaþ Pantolon',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Pantolon'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'ByOmer'), 
  'M', 'Gri', 349.90),

  ('Deri Ceket', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Ceket'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'BrandWholesale'), 
  'L', 'Siyah', 899.90),

  ('Kot Ceket', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Ceket'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'ÇiçekTekstil'),
  'M', 'Mavi', 699.90),

  ('Kýrmýzý Elbise',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Elbise'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'BahoTekstil'),
  'S', 'Kýrmýzý', 499.90),

  ('Lacivert Elbise', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Elbise'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'BahoTekstil'),
  'M', 'Lacivert', 549.90),

  ('Beyaz Gömlek',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Gömlek'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'KralTekstil'), 
  'M', 'Beyaz', 249.90),

  ('Mavi Gömlek',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Gömlek'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'MandosiTekstil'),
  'L', 'Mavi', 249.90),

  ('Siyah Etek',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Elbise'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'TenaTekstil'),
  'M', 'Siyah', 199.90),

  ('Beyaz Etek',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Elbise'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'YegülTekstil'), 
  'S', 'Beyaz', 199.90),

  ('Spor Ayakkabý',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Ayakkabý'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'BarýþTekstil'), 
  '42', 'Beyaz', 599.90),

  ('Klasik Ayakkabý', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Ayakkabý'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'ÇiçekTekstil'), 
  '43', 'Siyah', 699.90),

  ('Kemer',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Kemer'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'KoçTekstil'), 
  NULL, 'Kahverengi', 99.90),

  ('Þapka', (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Þapka'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'KoçTekstil'),
  NULL, 'Lacivert', 59.90),

  ('Kapüþonlu Sweatshirt', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Sweatshirt'), 
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'BeyazTekstil'), 
  'L', 'Gri', 299.90),

  ('Düz Sweatshirt',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Sweatshirt'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'DericioðullarýTekstil'),
  'M', 'Siyah', 279.90),

  ('Kýþlýk Mont', 
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Mont'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'DericioðullarýTekstil'),
  'XL', 'Lacivert', 999.90),

  ('Mevsimlik Mont',
  (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Mont'),
  (SELECT TedarikciID FROM Tedarikci WHERE Ad = 'KýrmýzýTekstil'),
  'L', 'Haki', 799.90);

--UrunStok Tablosuna Veri Ekleme
	INSERT INTO UrunStok ( UrunID,UrunAd,StokMiktari) 
	VALUES 
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Beyaz Tiþört'), 'Beyaz Tiþört', 320),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Siyah Tiþört'), 'Siyah Tiþört',  400),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kot Pantolon'), 'Kot Pantolon', 360),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kumaþ Pantolon'),'Kumaþ Pantolon', 490),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Deri Ceket'), 'Deri Ceket', 500),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kot Ceket'), 'Kot Ceket', 350),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kýrmýzý Elbise'), 'Kýrmýzý Elbise', 410),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Lacivert Elbise'),'Lacivert Elbise',  270),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Beyaz Gömlek'), 'Beyaz Gömlek', 480),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Mavi Gömlek'), 'Mavi Gömlek', 310),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Siyah Etek'), 'Siyah Etek', 120),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Beyaz Etek'),'Beyaz Etek',  260),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Spor Ayakkabý'),'Spor Ayakkabý',  440),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Klasik Ayakkabý'), 'Klasik Ayakkabý',  380),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kemer'), 'Kemer',  140),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Þapka'), 'Þapka', 370),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kapüþonlu Sweatshirt'), 'Kapüþonlu Sweatshirt', 330),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Düz Sweatshirt'), 'Düz Sweatshirt', 250),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Kýþlýk Mont'), 'Kýþlýk Mont', 410),
	((SELECT UrunID FROM Urun WHERE UrunAdi = 'Mevsimlik Mont'), 'Mevsimlik Mont',  370);



--Müþterilerin adress verilerini ekledik.MusteriID lere ulaþmak için join kullanarak müsterilerin Isimlarý üzerinden eriþtik.
-- Ahmet Yýlmaz
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Kavaklý Mah. 12. Sok. No:3', 'Ýstanbul', '34010', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Ahmet Yýlmaz';

-- Ayþe Demir
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ofis', 'Çiðdem Cad. No:45', 'Ankara', '06020', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Ayþe Demir';

-- Mehmet Kaya
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Yenimahalle 4. Blok', 'Ýzmir', '35030', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Mehmet Kaya';

-- Fatma Þahin
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Yazlýk', 'Liman Mah. No:18', 'Antalya', '07070', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Fatma Þahin';

-- Mustafa Arslan
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Barbaros Cad. No:22', 'Bursa', '16010', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Mustafa Arslan';

-- Zeynep Koç
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ofis', 'Fethi Mah. No:9', 'Eskiþehir', '26020', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Zeynep Koç';

-- Emre Yýldýz
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Doðanlar Mah. No:11', 'Samsun', '55000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Emre Yýldýz';

-- Elif Aydýn
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Yazlýk', 'Altýnkum Sk. No:7', 'Muðla', '48000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Elif Aydýn';

-- Hüseyin Çelik
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Orhan Sk. No:19', 'Trabzon', '61000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Hüseyin Çelik';

-- Seda Öztürk
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ofis', 'Hilal Cad. No:33', 'Konya', '42020', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Seda Öztürk';

-- Burak Aksoy
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Kurtuluþ Mah. No:10', 'Adana', '01010', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Burak Aksoy';

-- Gamze Karaca
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Karþýyaka Mah. No:5', 'Mersin', '33000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Gamze Karaca';

-- Onur Taþ
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ofis', 'Yeþil Cad. No:12', 'Kayseri', '38010', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Onur Taþ';

-- Selin Yýlmaz
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Pýnar Sk. No:6', 'Gaziantep', '27020', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Selin Yýlmaz';

-- Cem Þen
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Yazlýk', 'Deniz Cad. No:88', 'Çanakkale', '17000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Cem Þen';

-- Deniz Korkmaz
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Zafer Mah. No:20', 'Erzurum', '25000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Deniz Korkmaz';

-- Aslý Gündüz
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ofis', 'Akasya Cad. No:4', 'Malatya', '44000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Aslý Gündüz';

-- Caner Atak
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Çamlýk Mah. No:3', 'Balýkesir', '10020', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Caner Atak';

-- Pýnar Erdem
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Yazlýk', 'Kýyý Sk. No:2', 'Sinop', '57000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Pýnar Erdem';

-- Kaan Bulut
INSERT INTO MusteriAdres (AdresAdý, Adres, Sehir, PostaKodu, MusteriID)
SELECT 'Ev', 'Gül Sk. No:1', 'Aydýn', '09000', m.MusteriID
FROM Musteri m WHERE m.Isim = 'Kaan Bulut';


INSERT INTO SatisKanal (KanalAdi) VALUES
('Maðaza Ýçi'),
('Online'),
('Telefonla Sipariþ'),
('Sosyal Medya Satýþý');

--Satýþ Tablosunun Verilerini Ekledik
INSERT INTO Satis (MusteriID, PersonelID, SatisTarihi, ToplamTutar, SatisKanalID)
VALUES 
((SELECT MusteriID FROM Musteri WHERE Isim = 'Ahmet Yýlmaz'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Ebru Tekin'),
 '2025-05-11', 199.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Maðaza Ýçi')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Ayþe Demir'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Oðuzhan Balcý'),
 '2025-05-14', 199.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Mehmet Kaya'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Sýla Yücel'),
 '2025-05-06', 399.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Telefonla Sipariþ')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Fatma Þahin'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Tolga Kara'),
 '2025-05-01', 349.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Sosyal Medya Satýþý')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Mustafa Arslan'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Nazlý Çetin'),
 '2025-05-13', 899.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Sosyal Medya Satýþý')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Zeynep Koç'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Kerem Yýldýrým'),
 '2025-05-09', 699.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Maðaza Ýçi')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Emre Yýldýz'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Ýrem Aktaþ'),
 '2025-05-03', 499.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Maðaza Ýçi')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Elif Aydýn'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Gizem Altun'), 
 '2025-05-15', 549.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Maðaza Ýçi')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Hüseyin Çelik'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Dilara Önder'),
 '2025-04-30', 249.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Telefonla Sipariþ')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Seda Öztürk'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Barýþ Erkan'),
 '2025-05-08', 249.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Telefonla Sipariþ')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Burak Aksoy'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Melis Gökçe'),
 '2025-05-10', 199.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Telefonla Sipariþ')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Gamze Karaca'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Alper Demirci'),
 '2025-05-12', 199.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Onur Taþ'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Ceyda Aydýn'),
 '2025-05-05', 599.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Selin Yýlmaz'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Koray Þahin'),
 '2025-05-04', 699.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Cem Þen'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Ece Ünal'),
 '2025-05-07', 99.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Deniz Korkmaz'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Utku Öztürk'),
 '2025-05-02', 59.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Telefonla Sipariþ')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Aslý Gündüz'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Pelin Korkmaz'),
 '2025-05-13', 299.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Telefonla Sipariþ')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Caner Atak'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Serkan Aygün'),
 '2025-05-16', 279.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Pýnar Erdem'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Gizem Altun'),
 '2025-05-17', 999.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online')),

((SELECT MusteriID FROM Musteri WHERE Isim = 'Kaan Bulut'),
 (SELECT PersonelID FROM Personel WHERE Isim = 'Yiðitcan Boz'),
 '2025-05-11', 799.90,
 (SELECT SatisKanalID FROM SatisKanal WHERE KanalAdi = 'Online'));


 --SatýþDetay Tablosunun verileri eklendi
INSERT INTO SatisDetay (SatisID, UrunID, Adet, BirimFiyat) 
VALUES
(9000, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Beyaz Tiþört'), 1, 199.90),
(9001, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Siyah Tiþört'), 1, 199.90),
(9002, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kot Pantolon'), 1, 399.90),
(9003, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kumaþ Pantolon'), 1, 349.90),
(9004, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Deri Ceket'), 1, 899.90),
(9005, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kot Ceket'), 1, 699.90),
(9006, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kýrmýzý Elbise'), 1, 499.90),
(9007, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Lacivert Elbise'), 1, 549.90),
(9008, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Beyaz Gömlek'), 1, 249.90),
(9009, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Mavi Gömlek'), 1, 249.90),
(9010, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Siyah Etek'), 1, 199.90),
(9011, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Beyaz Etek'), 1, 199.90),
(9012, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Spor Ayakkabý'), 1, 599.90),
(9013, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Klasik Ayakkabý'), 1, 699.90),
(9014, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kemer'), 1, 99.90),
(9015, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Þapka'), 1, 59.90),
(9016, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kapüþonlu Sweatshirt'), 1, 299.90),
(9017, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Düz Sweatshirt'), 1, 279.90),
(9018, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Kýþlýk Mont'), 1, 999.90),
(9019, (SELECT UrunID FROM Urun WHERE UrunAdi = 'Mevsimlik Mont'), 1, 799.90);

--Odeme Tablsouna Veriler Eklendi
INSERT INTO Odeme (SatisID, OdemeTuru, Tutar, OdemeTarihi) 
VALUES
(9000, 'Havale', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9000 ), '2025-05-02 14:23:00'),
(9001, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9001 ), '2025-05-15 10:12:00'),
(9002, 'Kredi Kartý', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9002 ), '2025-05-09 16:35:00'),
(9003, 'Havale', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9003 ), '2025-05-04 11:47:00'),
(9004, 'Kredi Kartý',(SELECT ToplamTutar FROM Satis WHERE SatisID = 9004 ), '2025-05-12 17:55:00'),
(9005, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9005 ), '2025-05-07 13:30:00'),
(9006, 'Havale', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9006 ), '2025-05-18 09:21:00'),
(9007, 'Kredi Kartý', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9007 ), '2025-05-10 12:44:00'),
(9008, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9008 ), '2025-05-05 08:05:00'),
(9009, 'Kredi Kartý', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9009 ), '2025-05-14 19:10:00'),
(9010, 'Havale', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9010 ), '2025-05-03 15:27:00'),
(9011, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9011 ), '2025-05-17 18:02:00'),
(9012, 'Kredi Kartý', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9012 ), '2025-05-11 10:39:00'),
(9013, 'Havale', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9013 ), '2025-05-06 16:20:00'),
(9014, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9014 ), '2025-05-13 14:50:00'),
(9015, 'Kredi Kartý', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9015 ), '2025-05-01 09:14:00'),
(9016, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9016 ), '2025-05-08 13:13:00'),
(9017, 'Havale', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9017 ), '2025-05-16 17:01:00'),
(9018, 'Kredi Kartý', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9018 ), '2025-05-19 20:30:00'),
(9019, 'Nakit', (SELECT ToplamTutar FROM Satis WHERE SatisID = 9019 ), '2025-05-05 11:45:00');




--1. En çok satýlan 5 ürün

SELECT TOP 5 u.UrunAdi, SUM(sd.Adet) AS ToplamSatis
FROM SatisDetay sd
JOIN Urun u ON sd.UrunID = u.UrunID
GROUP BY u.UrunAdi
ORDER BY ToplamSatis DESC;


--2. Kategori bazýnda toplam satýþ tutarý

SELECT k.KategoriAdi, SUM(s.ToplamTutar) AS ToplamSatisTutari
FROM Satis s
JOIN SatisDetay sd ON s.SatisID = sd.SatisID
JOIN Urun u ON sd.UrunID = u.UrunID
JOIN Kategori k ON u.KategoriID = k.KategoriID
GROUP BY k.KategoriAdi
ORDER BY ToplamSatisTutari DESC;

--3. Müþteri harcama sýralamasý

SELECT m.Isim, SUM(s.ToplamTutar) AS ToplamHarcama
FROM Musteri m
JOIN Satis s ON m.MusteriID = s.MusteriID
GROUP BY m.Isim
ORDER BY ToplamHarcama DESC;

--4.En çok stoðu olan kategoriyi

SELECT TOP 1
    k.KategoriAdi,
    SUM(us.StokMiktari) AS ToplamStok
FROM Urun u
JOIN Kategori k ON u.KategoriID = k.KategoriID
JOIN UrunStok us ON u.UrunID = us.UrunID
GROUP BY k.KategoriAdi
ORDER BY ToplamStok DESC;



--5. Personel performans analizi (satýþ adedi ve tutarý)

SELECT p.Isim, COUNT(s.SatisID) AS SatisAdedi, SUM(s.ToplamTutar) AS ToplamSatisTutari
FROM Personel p
JOIN Satis s ON p.PersonelID = s.PersonelID
GROUP BY p.Isim
ORDER BY ToplamSatisTutari DESC;

--6. Satýþ kanallarýna göre gelir daðýlýmý

SELECT sk.KanalAdi, COUNT(s.SatisID) AS SatisAdedi, SUM(s.ToplamTutar) AS ToplamTutar
FROM SatisKanal sk
JOIN Satis s ON sk.SatisKanalID = s.SatisKanalID
GROUP BY sk.KanalAdi
ORDER BY ToplamTutar DESC;

--7. En çok sipariþ verilen þehirler

SELECT ma.Sehir, COUNT(s.SatisID) AS SiparisSayisi
FROM MusteriAdres ma
JOIN Musteri m ON ma.MusteriID = m.MusteriID
JOIN Satis s ON m.MusteriID = s.MusteriID
GROUP BY ma.Sehir
ORDER BY SiparisSayisi DESC;

--8. Ödeme türlerine göre daðýlým

SELECT o.OdemeTuru, COUNT(o.OdemeID) AS OdemeSayisi, SUM(o.Tutar) AS ToplamTutar
FROM Odeme o
GROUP BY o.OdemeTuru
ORDER BY ToplamTutar DESC;

--9. Tedarikçi bazýnda ürün sayýsý ve ortalama fiyat

SELECT t.Ad, COUNT(u.UrunID) AS UrunSayisi, AVG(u.Fiyat) AS OrtalamaFiyat
FROM Tedarikci t
JOIN Urun u ON t.TedarikciID = u.TedarikciID
GROUP BY t.Ad
ORDER BY UrunSayisi DESC;

--10. Günlere göre satýþ hacmi

SELECT CONVERT(DATE, s.SatisTarihi) AS Gun, COUNT(s.SatisID) AS SatisAdedi, SUM(s.ToplamTutar) AS GunlukCiro
FROM Satis s
GROUP BY CONVERT(DATE, s.SatisTarihi)
ORDER BY Gun;

--11. En pahalý 10 ürün

SELECT TOP 10 UrunAdi, Fiyat
FROM Urun
ORDER BY Fiyat DESC;

--12. Müþteri baþýna ortalama harcama

SELECT AVG(ToplamHarcama) AS OrtalamaMusteriHarcamasi
FROM (
    SELECT m.MusteriID, SUM(s.ToplamTutar) AS ToplamHarcama
    FROM Musteri m
    JOIN Satis s ON m.MusteriID = s.MusteriID
    GROUP BY m.MusteriID
) AS MusteriHarcamalari;

--13. Kategoriye göre ortalama ürün fiyatý

SELECT k.KategoriAdi, AVG(u.Fiyat) AS OrtalamaFiyat
FROM Kategori k
JOIN Urun u ON k.KategoriID = u.KategoriID
GROUP BY k.KategoriAdi
ORDER BY OrtalamaFiyat DESC;

--14. En çok tercih edilen bedenler

SELECT u.Beden, COUNT(*) AS SatisAdedi
FROM Urun u
JOIN SatisDetay sd ON u.UrunID = sd.UrunID
WHERE u.Beden IS NOT NULL
GROUP BY u.Beden
ORDER BY SatisAdedi DESC;

--15. Renk tercihleri

SELECT u.Renk, COUNT(*) AS SatisAdedi
FROM Urun u
JOIN SatisDetay sd ON u.UrunID = sd.UrunID
GROUP BY u.Renk
ORDER BY SatisAdedi DESC;

--16. Toplam stok adedi

SELECT 
    SUM(us.StokMiktari) AS GenelToplamStok
FROM UrunStok us;


--17. En fazla ürün çeþidine sahip tedarikçiler

SELECT t.Ad, COUNT(DISTINCT u.KategoriID) AS KategoriCesidi
FROM Tedarikci t
JOIN Urun u ON t.TedarikciID = u.TedarikciID
GROUP BY t.Ad
ORDER BY KategoriCesidi DESC;

--18. Satýþý olmayan ürünler

SELECT UrunAdi
FROM Urun
WHERE UrunID NOT IN (SELECT UrunID FROM SatisDetay);

--19. En Yüksek Fiyatlý Ürünü Satýn Alan Müþteriler 
SELECT 
    m.Isim AS MusteriAdi,
    m.Telefon
FROM 
    Musteri m
WHERE 
    m.MusteriID IN (
        SELECT s.MusteriID 
        FROM Satis s
        JOIN SatisDetay sd ON s.SatisID = sd.SatisID
        WHERE sd.UrunID = (
            SELECT TOP 1 UrunID 
            FROM Urun 
            ORDER BY Fiyat DESC
        )
    );
--20. En düþük fiyatlý 5 ürün
SELECT TOP 5 UrunAdi, Fiyat
FROM Urun
ORDER BY Fiyat ASC;


----------------------------------------
-- VERÝ GÜNCELLEME 

--Ürün fiyat güncelleme

UPDATE Urun 
SET Fiyat = 249.90 
WHERE UrunID = 3000 AND Fiyat < 250;

--Müþteri email güncelleme

UPDATE Musteri 
SET Email = 'yeni.email@example.com' 
WHERE MusteriID = 5000;

--Personel pozisyon güncelleme

UPDATE Personel 
SET Pozisyon = 'Kýdemli Satýþ Danýþmaný' 
WHERE PersonelID = 7001 AND Pozisyon = 'Satýþ Danýþmaný';

--Stok miktarý güncelleme

UPDATE UrunStok 
SET StokMiktari = 450 
WHERE UrunID = 3002 AND StokMiktari < 400;

--Tedarikçi telefon güncelleme

UPDATE Tedarikci 
SET Telefon = '02121234599' 
WHERE TedarikciID = 1001;


--Kategori açýklama güncelleme

UPDATE Kategori 
SET Aciklama = 'Yeni sezon ürünler' 
WHERE KategoriID = 2001;

--Satýþ kanalý adý güncelleme

UPDATE SatisKanal 
SET KanalAdi = 'E-ticaret' 
WHERE SatisKanalID = 8001 AND KanalAdi = 'Online';

--Müþteri adres güncelleme

UPDATE MusteriAdres 
SET Adres = 'Yeni mah. 5. sok. No:10' 
WHERE AdresID = 6001;

--Satýþ toplam tutar güncelleme (indirim uygulama)

UPDATE Satis 
SET ToplamTutar = ToplamTutar * 0.9 
WHERE SatisID = 9002 AND ToplamTutar > 300;

--Ürün rengi güncelleme
UPDATE Urun 
SET Renk = 'Koyu Mavi' 
WHERE UrunID = 3003 AND Renk = 'Mavi';




--------------------------------------------------------------------------------
--DELETE 


-- 1. UrunStok tablosundan 'Þapka' ürününü sil
DELETE FROM UrunStok WHERE UrunAd = 'Þapka';

-- 2. MusteriAdres tablosundan 'Ofis' adresli kaydý sil
DELETE FROM MusteriAdres WHERE AdresAdý = 'Ofis';


-- 3. Tedarikci tablosundan 'Aytenler' adlý tedarikçiyi sil
DELETE FROM Tedarikci WHERE Ad = 'Aytenler';

-- 4. Kategori tablosundan açýklamasý 'Su geçirmez, çok bölmeli, ergonomik sýrt destekli çantalar' olan kategoriyi sil
DELETE FROM Kategori WHERE Aciklama = 'Su geçirmez, çok bölmeli, ergonomik sýrt destekli çantalar'


--5. Personel tablosundan Ceyda Aydýný silmek.
---Birden fazla birbirine referans varsa o verinin baðýmlýlýkalrýný sildikten sonra silmeliyiz
-- Önce bu personelin yaptýðý satýþlarý bul
SELECT * FROM Satis WHERE PersonelID = (SELECT PersonelID FROM Personel WHERE Isim = 'Ceyda Aydýn');

-- Eðer bu satýþlar silinebilirse:
DELETE FROM SatisDetay WHERE SatisID IN (SELECT SatisID FROM Satis WHERE PersonelID 
= (SELECT PersonelID FROM Personel WHERE Isim = 'Ceyda Aydýn'));
DELETE FROM Odeme WHERE SatisID IN (SELECT SatisID FROM Satis WHERE PersonelID
= (SELECT PersonelID FROM Personel WHERE Isim = 'Ceyda Aydýn'));
DELETE FROM Satis WHERE PersonelID = (SELECT PersonelID FROM Personel WHERE Isim = 'Ceyda Aydýn');
DELETE FROM Personel WHERE Isim = 'Ceyda Aydýn';

 
-- 6. Bu sorgu 2025-05-10'dan önce yapýlmýþ tüm ödeme kayýtlarýný siler
DELETE FROM Odeme 
WHERE OdemeTarihi < '2025-05-10 00:00:00';


-- 7. Stok miktarý 30'den az olan ürünlerin stok kayýtlarýný silme
DELETE FROM UrunStok 
WHERE StokMiktari < 30;

-- 8.Hiç satýþ gerçekleþtirmemiþ personel kayýtlarýný silme
DELETE FROM Personel 
WHERE PersonelID NOT IN (
    SELECT DISTINCT PersonelID 
    FROM Satis 
    WHERE PersonelID IS NOT NULL
);

-- 9. Erzurum þehrindeki tüm müþteri adres kayýtlarýný silme
DELETE FROM MusteriAdres 
WHERE Sehir = 'Erzurum';


--10. Çanta kategorisindeki ürünleri toplu silme 
DELETE FROM SatisDetay 
WHERE UrunID IN (
    SELECT u.UrunID 
    FROM Urun u 
    JOIN Kategori k ON u.KategoriID = k.KategoriID 
    WHERE k.KategoriAdi = 'Çanta'
);

DELETE FROM UrunStok 
WHERE UrunID IN (
    SELECT u.UrunID 
    FROM Urun u 
    JOIN Kategori k ON u.KategoriID = k.KategoriID 
    WHERE k.KategoriAdi = 'Çanta'
);

DELETE FROM Urun 
WHERE KategoriID = (SELECT KategoriID FROM Kategori WHERE KategoriAdi = 'Çanta');