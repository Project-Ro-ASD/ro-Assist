# Hoş Geldiniz turu: sahneler

Hoş Geldiniz (ro-Assist) ilk KDE oturumunda açılan kısa bir turdur. Her tur
sayfasının ortasında o uygulamanın kısa bir **sahnesi** oynar. Bu belge
sahnelerin nasıl oynadığını, karelerin nasıl çekildiğini ve her sahnenin ne
gösterdiğini yazar. Sahne verisinin kendisi `qml/TourData.qml`'dedir; bu belge
onunla uyumlu tutulur.

## 1. Sahne biçimi

- **Temel:** Gerçek ekran görüntüleri + QML ile canlandırma (`qml/ScenePlayer.qml`).
  Video ve GIF yok; uygulama içindeki hareket (canlı fotoğraf, ekran görüntüsü
  bölge seçimi) birkaç ara kareyle gösterilir.
- **Canlandırma öğeleri:**
  - Fare imleci (`resources/brand/cursor.svg`) hedefe 1,3 sn'de gider (OutCubic).
  - Tıklama halkası vurgu renginde açılır (0,5 sn).
  - Kareler arasında 200 ms çapraz geçiş.
  - Sonda tıklanan yere ×1,14 yakınlaşma (2,4 sn, InOutSine), sonra geri
    uzaklaşma ve döngü baştan.
- **Klavye adımları** imleç yerine tuş göstergesi kullanır: karenin altında
  `Alt` + `Boşluk` gibi tuş kapakları belirir.
- **Hareketi azalt:** Plasma'da animasyon hızı 0 ise
  (`Kirigami.Units.longDuration === 0`) sahne oynamaz, son kare durgun gösterilir.
- **Duraklat düğmesi** her sahnede var. Ses yok.
- **Tema:** Sistemin renk şeması koyuysa koyu kareler, değilse açık kareler
  gösterilir; tema değişince sahne baştan başlar.

### Sahne verisi

`TourData.pages[n].scene` alanları:

| Alan | Anlamı |
|---|---|
| `frames` | Kare sayısı |
| `crop` | `true` ise kareden alt panel kırpılmıştır (yalnız uygulama penceresi) |
| `alts` | Her karenin ekran okuyucu açıklaması |
| `start` | İmlecin başlangıç noktası (karenin oranı, 0–1) |
| `steps[n]` | n. kareden n+1. kareye geçiş: `to` imleç buraya gidip tıklar, `keys` tuş göstergesi, `hold` bekleme (ms), `cursor` otomatik geçişte imleç görünsün mü |
| `zoom` | Sonda yakınlaşılacak nokta; `null` ise yakınlaşma yok |

Kareler `resources/tour/<sahne>-<light|dark>-NN.webp` adıyla `qrc:/tour/` altına
gömülür (`TourData.frameSource()`). `--smoke-test` her sayfayı açar ve her
karenin yüklendiğini denetler.

## 2. Çekim

- **Ortam:** Ro-ASD test diski (QEMU, UEFI) üstünde ayrı bir katman disk;
  Plasma, Ro-Theme 2.2.0, Inter, varsayılan duvar kâğıdı. Uygulamalar
  GitHub release RPM'lerinden kuruldu (SHA256SUMS ile doğrulandı).
- **Ölçü:** Ekran 2560×1600, ölçek %200. Kareler 1280×800'e küçültülüp WebP'ye
  çevrildi. `crop: true` sahnelerde alt panel kırpıldı: 1280×743.
- **Dil:** Kareler yalnız Türkçe arayüzden çekildi. Diğer dillerde metinler
  çevrilir ama sahneler Türkçe arayüzü gösterir.
- **Gürültü:** Rahatsız Etme açık, otomatik ekran kilidi kapalı. İmleç çekimde
  gizli; imleci sahne çizer.
- **Örnek içerik:** Yalnız CC0 ya da üretilmiş içerik. Fotoğraflar CC0 manzaralar
  (EXIF tarihli, 3 klasör, 1 canlı fotoğraf); müzik 8 üretilmiş albüm, 28 parça,
  kapak resmi dosyaya gömülü. Kişisel veri yok.
- **Kare üstü düzeltmeler:** Yeniden çekim uzun sürdüğü için küçük ad ve simge
  hataları karenin üstünde düzeltildi (bkz. §4).

Çekim ve düzeltme betikleri bu depoda değil; geliştiricinin makinesinde
duruyor. Kareler yeniden çekilirse bu belgedeki sahne akışı ve
`TourData.qml`'deki koordinatlar birlikte güncellenir.

## 3. Sahneler

### 3.1 KDE Plasma (`desktop`, 2 kare, panel görünür)

1. Masaüstü, altta Ro paneli.
2. Başlatıcı açık, Favoriler.

İmleç ekranın ortasından başlatıcı simgesine gider ve tıklar; başlatıcı açılır,
Favoriler alanına yakınlaşılır.

### 3.2 Arayın, geçiş yapın (`search`, 5 kare)

1. Masaüstünde iki pencere.
2. KRunner açık, "m" yazılmış.
3. "mü" yazılmış.
4. "müz" yazılmış; ilk sonuç Müzik.
5. Genel Bakış: pencereler ve masaüstleri.

Tuş göstergesi: `Alt` + `Boşluk` → kare 2; yazma ara karelerle; `Meta` + `W` →
kare 5. Yakınlaşma yok. Ön koşul: Müzik kurulu olmalı, yoksa ilk sonuç değişir.

### 3.3 Uygulama Mağazası (`store`, 3 kare)

1. Ana sayfa.
2. Keşfet, Oyunlar kategorisi.
3. SuperTuxKart önizlemesi, "Kur" düğmesi.

İmleç kenar çubuğunda Oyunlar'a, sonra bir oyun kartına tıklar; "Kur" düğmesine
yakınlaşılır. Çekim sahte katalogla yapıldı (ağ gerekmez).

### 3.4 Donanım Merkezi (`control`, 3 kare)

1. Genel Bakış: işlemci, ekran kartı, bellek, depolama.
2. Güç sayfası, Dengeli seçili.
3. Aynı sayfa, Performans seçili.

İmleç kenar çubuğunda Güç'e, sonra Performans'a tıklar; seçime yakınlaşılır.
Sürücü kurulumu bilerek gösterilmez (her kullanıcıda olmayan bir donanım).

### 3.5 Galeri (`gallery`, 5 kare)

1. Aylara göre fotoğraflar.
2. Görüntüleyicide canlı fotoğraf.
3. Canlı fotoğraf oynarken üç ara kare (3–5).

İmleç canlı fotoğrafa, sonra "Canlı" düğmesine tıklar; ara kareler imleç
görünürken akar, ardından yakınlaşılır.

### 3.6 Müzik (`music`, 3 kare)

1. Kütüphane, Albümler.
2. Kütüphane, Şarkılar.
3. Şimdi Çalıyor.

İmleç Şarkılar'a, sonra bir şarkıya tıklar; Şimdi Çalıyor ekranına
yakınlaşılır. Müzik ISO'da kurulu gelmez; kurulu değilse sayfadaki düğme onu
Uygulama Mağazası'nda gösterir (`packageId: ro-music`).

### 3.7 Günlük işler (`tools`, 5 kare)

1. Dosyalar, Belgeler klasörü.
2. Sağ tık menüsü: Kes, Kopyala, Yeniden adlandır, Çöpe taşı.
3. Ekran Görüntüsü, bölge seçimi.
4. Bölge seçili, araç çubuğu.
5. Sistem Ayarları, Yazıcılar.

İmleç bir dosyaya sağ tıklar; `Print` tuş göstergesiyle Ekran Görüntüsü açılır;
bölge seçimi imleçsiz akar; son kare Yazıcılar sayfası, sağ üstteki düğmeye
yakınlaşılır.

## 4. Kare üstünde yapılan düzeltmeler

Çekim ortamındaki sahte katalog ve paket adları gerçek sistemde görünmeyecek
şeyler gösteriyordu. Bunlar karenin üstünde, gerçek uygulama simgeleriyle
düzeltildi:

- **Mağaza ana sayfası:** Vitrindeki "Ro-Terminal" kartı Uçbirim (açık tema) ve
  Galeri (koyu tema) oldu. "Ro-Store", "Ro-Control", "Ro-Printer" yerine
  Uygulama Mağazası, Donanım Merkezi, Yazıcılar adları ve simgeleri kondu.
- **Keşfet, Oyunlar:** "Örnek uygulama N" kartları yerine Linux'ta çalışan
  gerçek oyunlar kondu: 0 A.D., Luanti, SuperTux, Xonotic, OpenTTD,
  The Battle for Wesnoth, Hedgewars, Warzone 2100 (simgeler Papirus).

## 5. Eksikler

- İngilizce (ve diğer dillerde) kareler yok; sahneler Türkçe arayüzü gösterir.
- Kare açıklamaları (`alts`) yalnız Türkçe ve İngilizcede çevrili.
- Donanım Merkezi kareleri sanal makinede çekildi; gerçek donanımda algılayıcı
  değerleri daha dolu görünür.
