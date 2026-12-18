# ro-Assist

**Hoş Geldiniz: Ro-ASD'nin ilk oturum turu.**

ro-Assist (kullanıcıya görünen adı *Hoş Geldiniz*, İngilizcede *Welcome*),
Ro-ASD kurulumunun ilk KDE Plasma oturumunda açılan kısa bir turdur.
Masaüstünü ve sistemle gelen uygulamaları tanıtır:

| Sayfa | Gösterdiği |
| :--- | :--- |
| KDE Plasma | Panel ve uygulama başlatıcı |
| Arayın, geçiş yapın | KRunner (Alt + Boşluk) ve Genel Bakış (Meta + W) |
| Uygulama Mağazası | Kategoriden oyun bulma ve önizleme |
| Donanım Merkezi | Canlı genel bakış ve güç profili |
| Galeri | Aylara göre fotoğraflar ve canlı fotoğraf |
| Müzik | Albümler, şarkılar ve Şimdi Çalıyor |
| Günlük işler | Dosyalar, Ekran Görüntüsü ve Yazıcılar |

Her sayfada, uygulamanın gerçek ekran görüntülerinden hazırlanmış kısa bir
sahne oynar: imleç hedefe gider, tıklama halkası açılır, sonda yavaşça
yakınlaşılır. Plasma'da animasyonlar kapalıysa sahnenin son karesi durgun
gösterilir. Uygulama sayfalarındaki düğme uygulamayı açar; uygulama kurulu
değilse Uygulama Mağazası'nda gösterir.

ro-Assist sistemde iş yapmaz: paket güncellemez, sürücü kurmaz, ayar
değiştirmez. 0.2 serisindeki bakım merkezi kaldırıldı; güncellemeler
Uygulama Mağazası'nda, yazıcılar Sistem Ayarları'ndadır.

Arayüz, Ro-ASD kurulum aracıyla aynı dilleri destekler: Türkçe, İngilizce,
İspanyolca, Almanca, Fransızca, Brezilya Portekizcesi, İtalyanca, Rusça,
Basitleştirilmiş Çince, Japonca, Arapça ve Farsça (sağdan sola).

## Komut Satırı

| Komut | Açıklama |
| :--- | :--- |
| `ro-assist` | Turu açar. |
| `ro-assist --autostart` | Tur henüz görülmediyse açar (oturum açılışındaki otomatik başlatma). |
| `ro-assist --reset-welcome` | Turu bir sonraki oturumda yeniden gösterir. |
| `ro-assist --language <kod>` | Başka bir arayüz dili kullanır (`tr`, `pt_BR`, `ar` …). |
| `ro-assist --page <n>` | Turu *n*. sayfadan açar (0 = karşılama, 8 = bitiş). |
| `ro-assist --smoke-test` | Bütün sayfaları açar, bütün sahne karelerini denetler ve çıkar. |
| `ro-assist --screenshot <dosya>` | `--screenshot-delay` ms sonra pencere görüntüsünü kaydeder ve çıkar (QA). |

## Belgeler

- [Kurulum ve sistem entegrasyonu](INSTALL.md)
- [Derleme ve test](BUILD.md)
- [Mimari](ARCHITECTURE.md)
- [Yapılandırma](CONFIGURATION.md)
