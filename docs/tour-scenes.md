# Hoş Geldiniz turu: sahne senaryoları

Durum: TASLAK (2026-12-17). Çekim, ISO'daki Ro uygulamaları son sürümlerine
güncellendikten sonra yapılır.

Hoş Geldiniz (ro-Assist) iş yapan bir bakım merkezi olmaktan çıkıp tur
uygulamasına dönüşüyor. Her tur sayfasının ortasında o uygulamanın kısa bir
**sahnesi** oynar. Bu belge sahnelerin ne göstereceğini, nasıl çekileceğini ve
çekimden önce düzelmesi gerekenleri yazar.

Prototip: tasarım tuvali "Hoş Geldiniz — tur prototipi" (claude.ai artifact).

## 1. Sahne biçimi

- **Temel:** Ekran görüntüsü + QML ile canlandırma. Canlandırma öğeleri:
  fare imleci, tıklama halkası (Ro'nun halka/yay imzası, 2 px vurgu rengi),
  tıklanan yere yakınlaşma, kareler arasında 200 ms çapraz geçiş.
- **Gerçek video** yalnız uygulamanın içindeki hareket gösterilecekse
  kullanılır. Biçim WebM (AV1, olmazsa VP9), sessiz, en çok 3 sn. GIF
  kullanılmaz.
- **Klavye sahneleri** imleç yerine tuş göstergesi kullanır: ekranın altında
  `Alt` + `Boşluk` tuş kapakları belirir, basılınca kısa süre koyulaşır.
- **Süre:** 7 sn döngü. Çok kareli sahnede en çok 10 sn.
- **Hareketi azalt:** Sistem ayarı açıksa ya da animasyon hızı 0 ise sahne
  oynamaz; son kare durgun gösterilir (`Kirigami.Units.longDuration === 0`).
- **Duraklat düğmesi** her sahnede var. Ses yok.

### Zaman şablonu (tek tıklamalı sahne)

| Zaman | Olay |
|---|---|
| 0.0–0.6 sn | İmleç başlangıç noktasında belirir |
| 0.6–2.4 sn | İmleç hedefe gider (OutCubic) |
| 2.4 sn | Tıklama halkası açılır |
| 2.6 sn | Sonraki kare (200 ms çapraz geçiş) |
| 3.0–5.5 sn | Hedefin çevresine yavaş yakınlaşma (en çok ×1.14) |
| 5.5–6.5 sn | Geri uzaklaşma |
| 6.5–7.0 sn | Bekleme, imleç kaybolur |

## 2. Ortak çekim kuralları

- **Dört hâl:** Her sahne Türkçe ve İngilizce, açık (Ro Açık) ve koyu (Ro Koyu)
  tema için ayrı çekilir. Uygulama sistem dili ve temasına göre doğru hâli
  seçer, yoksa Türkçe/açık.
- **Ortam:** Temiz bir sanal makine ya da Donanım Merkezi için gerçek bir
  makine. ISO'dan kurulmuş, Ro-Theme son sürümü, Inter yazı tipi, varsayılan
  duvar kâğıdı `Ro`. Kullanıcı adı ve avatar sahnede görünecekse sabit bir
  örnek ad kullanılır.
- **Ölçü:** Uygulama penceresi 1280×800 mantıksal pikselde, ekran ölçeği %200.
  Böylece görüntü %150'lik ekranda da net kalır.
- **Gürültü:** "Rahatsız etme" açık, bildirim ve güncelleme rozetleri kapalı.
  Saat sahnede görünecekse panel saatinin durduğu an kaydedilir.
- **İmleç:** Çekimde gizlenir; imleci sahne canlandırması çizer.
- **Örnek içerik:** Yalnız CC0 ya da Ro'nun kendi ürettiği içerik. Kişisel veri,
  gerçek e-posta, gerçek dosya adı olmaz.
- **Dosya düzeni:** `data/tour/<sahne>/<dil>-<tema>/<NN>-<ad>.png|webm`.
  Örnek: `data/tour/store/tr-light/01-home.png`. Her sahnenin yanında hedef
  koordinatlarını ve zamanlamayı tutan bir `scene.json` olur.
- **Yeniden üretilebilirlik:** Uygulamaların QA bayrakları (aşağıda) ile çekim
  betiklenir; her sürümde aynı kareler yeniden alınır.

## 3. Sahneler

Hedef ve kareler bugünkü kodun `origin/main` durumuna göre yazıldı (2026-12-17).
Arayüz son sürümle değişirse kareler o sürüme göre güncellenir.

### 3.1 KDE Plasma (masaüstü)

- **Göstereceği:** Panel ve başlatıcı.
- **Kareler:**
  1. Boş masaüstü: `Ro` duvar kâğıdı, altta yüzen panel (56 px). Soldan sağa:
     başlatıcı, sabitlenmiş uygulamalar (Dosyalar, Konsole, Sistem Ayarları),
     sistem tepsisi (Ro Denetim Merkezi dahil), saat, "Masaüstüne göz at".
  2. Başlatıcı açık (ro-launcher): "Ara…" kutusu, Favoriler, Son Dosyalar.
- **İmleç:** Ekranın ortasından başlatıcı simgesine gider, tıklar. Kare 2'ye
  geçilir, Favoriler alanına yakınlaşılır.
- **Video:** Gerekmez.
- **Not:** Varsayılan favorilerde "tarayıcı" var, ama canlı ISO'da tarayıcı yok.
  Favoriler kareye bu hâliyle girmemeli (bkz. §4).

### 3.2 Arayın, geçiş yapın

- **Göstereceği:** KRunner ve Genel Bakış.
- **Kareler:**
  1. Masaüstü, bir iki pencere açık.
  2. KRunner açık, "müz" yazılmış; ilk sonuç Müzik uygulaması, ardından
     `~/Müzik` klasörü ve Ses ayarı. (EN: "mus", Music.)
  3. Genel Bakış (Meta+W): pencereler ve masaüstleri.
- **Tuş göstergesi:** `Alt` + `Boşluk` → kare 2; `Meta` + `W` → kare 3.
- **Video:** Gerekmez. Yazma, 3 ara kareyle ("m", "mü", "müz") gösterilir.
- **Kısayollar:** Hepsi KDE varsayılanı; Ro ayarlamıyor. Ro bunları
  değiştirirse sahne de değişir.
- **Ön koşul:** Müzik kurulu olmalı, yoksa ilk sonuç değişir.

### 3.3 Uygulama Mağazası (Ro-Store)

- **Göstereceği:** Kategoriden uygulama bulmak.
- **Kareler:**
  1. Ana sayfa.
  2. Keşfet, "Oyun" kategorisi seçili, sekme şeridi açık.
  3. Bir oyun kartına tıklanınca sağdan açılan önizleme paneli ("Kur" düğmesi,
     ekran görüntüleri).
- **İmleç:** Kenar çubuğunda "Oyun" → tıkla (kare 2) → bir karta git → tıkla
  (kare 3) → "Kur" düğmesine yakınlaş.
- **Çekim:** `--qa-fake-catalog --qa-open-explore --qa-explore-category oyun
  --qa-open-preview <id> --qa-window-size 1280x800 --qa-screenshot <dosya>`.
  Ağ gerekmez; bu kipte kurulum gibi işlemler engellidir.
- **Video:** İsteğe bağlı. Panelin kayarak açılması QML'de kare 3'ün sağdan
  kaydırılmasıyla taklit edilir.

### 3.4 Donanım Merkezi (ro-Control)

- **Göstereceği:** Canlı durum ve güç profili.
- **Kareler:**
  1. Genel Bakış ("Sisteme Genel Bakış"): CPU, GPU, Bellek ve Depolama kartları.
  2. Güç sayfası, "Sistem güç profili" Dengeli seçili.
  3. Aynı sayfa, Performans seçili.
- **İmleç:** Kenar çubuğunda Güç → tıkla (kare 2) → Performans → tıkla
  (kare 3) → seçime yakınlaş.
- **Video:** İsteğe bağlı. Kare 1'deki "Kaynak Etkinliği" grafiği için en çok
  2 sn'lik bir döngü.
- **Ön koşul:** Gerçek donanım. Sanal makinede algılayıcılar boş görünür.
  `power-profiles-daemon` çalışmalı; yoksa `RO_CONTROL_MOCK_POWER_CONTROL`
  ile taklit edilir.
- **Bilerek dışarıda:** Sürücü kurulumu (NVIDIA). Her kullanıcıda olmayan bir
  donanımı tanıtmak kafa karıştırır; metinde yalnız söz edilir.

### 3.5 Galeri (Ro-Gallery)

- **Göstereceği:** Tarihe göre fotoğraflar ve canlı fotoğraf.
- **Kareler:**
  1. Fotoğraflar ızgarası, "Günler" görünümü; kenar çubuğunda Kitaplık, albümler.
  2. Görüntüleyicide açılmış canlı fotoğraf, üstte "Canlı" düğmesi.
  3. "Canlı" basılınca hareketli kısım oynar.
- **İmleç:** Canlı fotoğraf işaretli hücreye → tıkla (kare 2) → "Canlı" → tıkla
  (kare 3).
- **Çekim:** `--size 1280x800 --screenshot <dosya>`, `--viewer-shot <dosya>`.
- **Video:** Kare 3 gerçek video (2 sn WebM).
- **İçerik:** Depodaki CC0 üretim betikleri
  (`make-fixtures.py`, `make-live-fixtures.py`, `make-video-fixtures.sh`).
  30–60 fotoğraf (EXIF tarihli, 2–3 klasöre bölünmüş), 2–3 video, 1 panorama,
  1 canlı fotoğraf, 1 adet 360° fotoğraf.

### 3.6 Müzik (Ro-Music)

- **Göstereceği:** Albümden çalmak.
- **Kareler:**
  1. Kütüphane, "Albümler" sekmesi, kapak ızgarası.
  2. Albüm ayrıntısı, "Tümünü oynat".
  3. Şimdi Çalıyor: büyük kapak, dalga biçimli ilerleme çubuğu.
- **İmleç:** Bir kapağa → tıkla (kare 2) → "Tümünü oynat" → tıkla (kare 3).
- **Video:** Kare 3 gerçek video (2 sn): dalga, kapağın büyümesi, arka plan rengi.
- **İçerik:** 6–10 CC0 albüm, her biri 3–5 parça, 4–6 sanatçı, 3–4 tür. Kapak
  resmi dosyaya gömülü olmalı; uygulama klasördeki `cover.jpg`'yi okumuyor.
- **Ön koşul:** Müzik ISO'da yok (kullanıcının seçimi); çekim ortamına ayrıca
  kurulur.

### 3.7 Günlük işler (Dosyalar, Ekran Görüntüsü, Yazıcılar)

Üç kısa bölüm arka arkaya, her biri yaklaşık 3 sn, toplam 10 sn.

1. **Dosyalar:** Belgeler klasörü, Ayrıntılar görünümü. Bir dosyaya sağ tık →
   Ro'ya özgü menü (üstte dört büyük düğme: Kes, Kopyala, Yeniden adlandır,
   Çöpe taşı). Düğme satırına yakınlaşılır.
2. **Ekran Görüntüsü:** Bölge seçimi (büyüteç, boyut etiketi) → "Kopyala" →
   sağ altta "Yakalama tamamlandı" bildirimi. Bölge seçimi gerçek video
   (3 sn); bildirim durgun kare.
3. **Yazıcılar:** Sistem Ayarları → Yazıcılar sayfası, "Yazıcı Ekle" düğmesine
   tıklama ve yakınlaşma. Bu sayfa KDE'nin kendi sayfası (Ro-Printer'ın kendi
   arayüzü yok); etiketler Ro kurulu sistemde doğrulanmalı.

## 4. Çekimden önce düzelmesi gerekenler

Aşağıdakiler düzelmeden çekilen sahneler ya yanlış ad gösterir ya da İngilizce
hâli çekilemez.

| Bileşen | Sorun | Kaynak |
|---|---|---|
| Ro-Store | Arayüz yalnız Türkçe; İngilizce çeviri altyapısı yok (qsTr/.ts yok) | `qml/` geneli |
| Ro-Store | Sahte katalogda Ro uygulamaları "Ro-Control", "Ro-Store" adıyla geçiyor | `src/UnifiedCatalogFeeder.cpp:168` |
| Ro-Store | Sahte katalogdaki ekran görüntüleri `file:///out/...` yolunu gösteriyor | `qml/Main.qml:280` |
| Ro-Music | Arayüz yalnız Türkçe; .ts/QTranslator yok | `qml/` geneli |
| Ro-Music | Ayarlarda hâlâ "Ro-Music" yazıyor | `qml/pages/SettingsPage.qml:113` |
| ro-Control | Sürücü sayfasında "RO Store" / "Ro-Store" geçiyor; "Uygulama Mağazası" olmalı | `src/qml/DriverPage.qml:35-40,1092` |
| ro-ScreenShot | Bozuk Türkçe çeviriler ("Capture" → "Esir almak" vb.) | `i18n/ro-screenshot_tr.ts:168,856,957` |
| ro-ScreenShot | Print kısayolları çelişkili: `.desktop` Print = tam ekran, Shift+Print = bölge; uygulama içi varsayılan bölge = Ctrl+Shift+Print, Shift+Print = son bölge | `data/*.desktop:22-58`, `src/core/shortcuts/ShortcutManager.cpp:17-48` |
| ro-ScreenShot | Paket henüz Ro deposunda (R2) değil | Ro-image-compose `docs/PROFILE-V3.md:42` |
| ro-launcher | Varsayılan favorilerde tarayıcı var, canlı ISO'da tarayıcı yok | ro-widgets `ro-launcher/contents/config/main.xml:22` |
| Ro-Theme-Docs | 07 "Masaüstünü göster yok" diyor, yerleşim betiği "Masaüstüne göz at" ekliyor | `docs/tema/07-panel-and-layout.md:145,198` |
| Ro-Theme-Docs | 19 hâlâ KDE `scale` efektini yazıyor; Ro `ro-window-motion` kullanıyor | `docs/tema/19-kwin-effects-and-glass.md:150` |
| Ro-Theme-Docs | Uygulama rehberi 7. bölüm "Noto Sans" diyor; FNT-01 B (2026-12-08) Inter | `docs/uygulama-rehberi/07-diger-uygulamalar.md` |

## 5. Sürüm durumu (2026-12-17)

ISO: integration-0004.

| Depo | Son etiket | Etiketten sonra commit | ISO'da |
|---|---|---|---|
| Ro-Store | v1.3.0 | 6 | 1.3.0 |
| ro-Control | v1.4.0 | 2 | 1.3.5 |
| Ro-Gallery | v0.5.2 | 2 | 0.5.2 |
| Ro-Music | v0.1.0 | 2 | yok |
| Ro-KDE-Dolphin | v0.3.0 | 2 | dolphin 26.12.0 (roasd1) |
| ro-ScreenShot | v1.0.0 | 2 | 1.0.0 |
| Ro-Printer | v0.1.0 | 1 | yok |
| Ro-Theme | v2.2.0 | 0 | 2.0.17 |

Sıra: (1) son sürümler etiketlenip yayımlanır, (2) ISO bu sürümlerle
güncellenir, (3) sahneler o ISO'dan çekilir.
