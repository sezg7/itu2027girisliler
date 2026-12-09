# İTÜ 2027 Girişliler

İTÜ 2027 hedefiyle YKS'ye hazırlanan öğrenciler için ortak deneme takvimi ve çalışma alanı. Uygulama Türkçe hazırlanmış, mobil uyumlu statik bir web sitesidir; arayüz `index.html` içinde, ortak hesap ve topluluk verileri Supabase tarafındadır.

**Canlı site:** [https://sezg7.github.io/itu2027girisliler/](https://sezg7.github.io/itu2027girisliler/)

## Özellikler

- TYT, AYT ve branş denemeleri için ortak takvim, katılım ve sonuç paylaşımı
- Ortak deneme sıralaması ve kişisel gelişim grafikleri
- Kullanıcı adıyla giriş, profiller ve profil fotoğrafları
- Cihazlar arasında eşitlenen YKS çalışma planlayıcısı ve haftalık PDF çıktısı
- Soru duvarı, çalışma masası, sohbet ve geri bildirim alanları
- Denemeler, üyeler ve gelen talepler için yönetici paneli
- Mobil menü, açık/koyu tema ve mobil görünüm

## Depo dosyaları

| Dosya | Açıklama |
|---|---|
| `index.html` | Uygulamanın arayüzü ve istemci tarafı kodu. Ayrı bir derleme adımı yoktur. |
| `supabase.sql` | Ana Supabase şeması, RLS politikaları, kimlik doğrulama işlevleri ve başlangıç denemeleri. |
| `supabase-planner-sync-migration.sql` | Planlayıcı verilerini kullanıcı hesabıyla bulutta saklamak için migration. |
| `supabase-club-media-migration.sql` | Profil fotoğrafları için `club-media` Storage bucket'ı ve politikaları. |
| `supabase-study-tracking-migration.sql` | Çalışma kayıtları ve haftalık çalışma sıralaması için migration. |

## Yayınlama

GitHub Pages, `main` dalının kök klasöründeki dosyaları yayımlar. Yeni bir sürümü yayımlamak için değişiklikleri `main` dalına birleştirin; Pages yayını otomatik başlar. GitHub deposunda **Settings → Pages** bölümünden yayın durumunu kontrol edebilirsiniz. `index.html` kökte olduğu için ayrıca build veya paket kurulum komutu gerekmez.

Netlify bu GitHub Pages yayınıyla aynı şey değildir. Netlify'daki eski adresin otomatik olarak güncellendiği varsayılmamalıdır; ziyaretçilerle paylaşılacak güncel adres yukarıdaki GitHub Pages bağlantısıdır.

## Supabase kurulumu ve veri güvenliği

1. Supabase projesinde değişiklik yapmadan önce mevcut veritabanı ve Storage dosyaları için yedek alın.
2. Yeni bir veritabanı kuruluyorsa `supabase.sql` dosyasını inceleyip Supabase **SQL Editor** üzerinden çalıştırın. Bu dosya ana tablo ve politikaların yanı sıra planlayıcı tablosunu ve `club-media` ayarlarını da içerir.
3. Mevcut, kullanıcı verisi bulunan bir projede ana SQL dosyasını gelişigüzel yeniden çalıştırmayın. Dosya şema ve RLS politikalarını günceller ve kullanıcı adı `wizard` olan mevcut profili yönetici yapar. Bu yönetici atamasının ve değişecek politikaların hedef projeye uygun olduğunu çalıştırmadan önce doğrulayın.
4. Ayrı migration dosyalarını yalnızca ilgili özellik mevcut şemada eksikse ve gerçek veritabanı yapısı kontrol edildikten sonra uygulayın. Ana SQL dosyasındaki işlemlerle örtüşebilirler; hepsini sırayla ve düşünmeden çalıştırmak gerekmez.
5. Uygulama çalışırken kullanıcı, profil, deneme veya Storage verilerini silen sorgular çalıştırmayın. Mevcut denemeler otomatik olarak silinmez ya da birleştirilmez.

İstemci, tarayıcıdan Supabase'e bağlanır. `index.html` içindeki proje URL'si ve **publishable/anon** anahtarı istemci tarafında kullanılmak içindir; Supabase `service_role` anahtarını HTML'e, GitHub'a veya kullanıcılarla paylaşılan bir dosyaya koymayın. `club-media` herkese açık görsel sunumu için yapılandırılmıştır; buraya özel veya hassas fotoğraf yüklemeyin.

Yeni bir Supabase projesi kullanacaksanız `index.html` içindeki istemci yapılandırmasını yalnızca o projenin URL'si ve publishable/anon anahtarıyla değiştirin. Gerçek kullanıcı şifrelerini kaynak koda veya sohbete eklemeyin. E-posta onayı açıksa, kayıt sonrası girişten önce e-posta onayının tamamlanması gerekebilir.

## Yerel kontrol

Uygulama statik bir HTML dosyasıdır ve depoda `package.json` veya otomatik test komutu bulunmaz. Değişiklikleri doğrulamak için yayımlanan sayfayı açıp masaüstü ve dar mobil ekranda giriş, takvim, profil ve ilgili yönetici görünümünü kontrol edin. Supabase'e yazma yapan işlemleri yalnızca uygun test hesabıyla ve test verisi kullanarak deneyin.
