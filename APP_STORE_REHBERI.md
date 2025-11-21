# App Store'a Yükleme Rehberi - KanunaSor

Bu rehber, KanunaSor iOS uygulamasını App Store'a yüklemek için gereken tüm adımları içerir.

## Ön Hazırlık

### 1. Apple Developer Hesabı
- **Gerekli:** Apple Developer Program üyeliği ($99/yıl)
- Hesabınız yoksa: https://developer.apple.com/programs/ adresinden kayıt olun
- Hesabınız varsa: https://developer.apple.com/account/ adresinden giriş yapın

### 2. Gerekli Bilgiler
- Apple ID (Developer hesabınız)
- Uygulama adı: **KanunaSor**
- Bundle ID: **com.kanunasor.app**
- Uygulama kategorisi: Hukuk / Eğitim / İş
- Yaş sınırı: 4+ (veya uygun kategori)

---

## Adım 1: Xcode'da Proje Ayarları

### 1.1 Development Team Ayarlama

1. Xcode'da `KanunaSor.xcodeproj` dosyasını açın
2. Sol panelde proje adına (mavi ikon) tıklayın
3. "Signing & Capabilities" sekmesine gidin
4. "Team" dropdown'ından Apple Developer hesabınızı seçin
5. "Automatically manage signing" seçeneğinin işaretli olduğundan emin olun
6. Bundle Identifier'ın `com.kanunasor.app` olduğunu kontrol edin

### 1.2 App Icon Ekleme

1. `KanunaSor/Assets.xcassets/AppIcon.appiconset/` klasörüne gidin
2. Görselinizi aşağıdaki boyutlarda hazırlayın:
   - **1024x1024 px** (App Store için - PNG formatında, şeffaf olmamalı)
   - Diğer boyutlar Xcode tarafından otomatik oluşturulacak

3. Xcode'da:
   - Assets.xcassets > AppIcon'a tıklayın
   - 1024x1024 boyutundaki görseli "App Store" kısmına sürükleyin
   - Veya görseli Finder'dan sürükleyip bırakın

### 1.3 Launch Image Ekleme (Opsiyonel)

1. `KanunaSor/Assets.xcassets/LaunchImage.imageset/` klasörüne gidin
2. Launch image görsellerini ekleyin (1x, 2x, 3x boyutlarında)

---

## Adım 2: Build ve Test

### 2.1 Simulator'da Test

1. Xcode'da üst kısımdan bir simulator seçin (örn: iPhone 15)
2. ⌘+R tuşlarına basarak uygulamayı çalıştırın
3. Uygulamanın https://kanunasor.com adresini yüklediğini kontrol edin
4. Dosya seçme, kaydetme gibi özellikleri test edin

### 2.2 Gerçek Cihazda Test

1. iPhone'unuzu Mac'e bağlayın
2. Xcode'da cihazınızı seçin
3. "Trust This Computer" mesajını onaylayın
4. ⌘+R ile uygulamayı cihazınıza yükleyin
5. Ayarlar > Genel > VPN ve Cihaz Yönetimi'nden developer sertifikanızı onaylayın
6. Uygulamayı açıp test edin

---

## Adım 3: Archive Oluşturma

### 3.1 Build Configuration

1. Xcode'da üst kısımdan "Any iOS Device" veya gerçek cihazınızı seçin
   - ⚠️ Simulator seçiliyse Archive oluşturamazsınız!

2. Product menüsünden "Scheme" > "Edit Scheme" seçin
3. "Run" sekmesinde "Build Configuration"ın "Release" olduğundan emin olun
4. "Close" butonuna tıklayın

### 3.2 Archive

1. Xcode menüsünden: **Product > Archive**
2. Archive işlemi tamamlanana kadar bekleyin (birkaç dakika sürebilir)
3. Archive tamamlandığında "Organizer" penceresi otomatik açılacak
4. Eğer açılmazsa: **Window > Organizer** menüsünden açın

### 3.3 Archive Doğrulama

1. Organizer penceresinde oluşturduğunuz archive'i seçin
2. "Distribute App" butonuna tıklayın
3. "Validate App" seçeneğini seçin (önce doğrulama yapmanız önerilir)
4. "Next" butonuna tıklayın
5. Distribution options'da "App Store Connect" seçin
6. "Next" butonuna tıklayın
7. "Automatically manage signing" seçeneğini seçin
8. "Next" butonuna tıklayın
9. Validation tamamlanana kadar bekleyin
10. Hata varsa düzeltin ve tekrar deneyin
11. Validation başarılıysa "Done" butonuna tıklayın

---

## Adım 4: App Store Connect Kurulumu

### 4.1 App Store Connect'e Giriş

1. https://appstoreconnect.apple.com adresine gidin
2. Apple Developer hesabınızla giriş yapın

### 4.2 Yeni Uygulama Oluşturma

1. "My Apps" butonuna tıklayın
2. Sol üstteki "+" butonuna tıklayın
3. "New App" seçeneğini seçin
4. Aşağıdaki bilgileri doldurun:
   - **Platform:** iOS
   - **Name:** KanunaSor
   - **Primary Language:** Turkish (veya English)
   - **Bundle ID:** com.kanunasor.app (dropdown'dan seçin, yoksa oluşturun)
   - **SKU:** kanunasor-app (benzersiz bir kod, değiştirilemez)
   - **User Access:** Full Access (veya uygun seçenek)
5. "Create" butonuna tıklayın

### 4.3 Bundle ID Oluşturma (Gerekirse)

Eğer Bundle ID listede yoksa:

1. https://developer.apple.com/account/resources/identifiers/list adresine gidin
2. "+" butonuna tıklayın
3. "App IDs" seçeneğini seçin
4. "Continue" butonuna tıklayın
5. **Description:** KanunaSor App
6. **Bundle ID:** com.kanunasor.app
7. **Capabilities:** 
   - Push Notifications (işaretleyin)
   - Associated Domains (gerekirse)
8. "Continue" ve "Register" butonlarına tıklayın

---

## Adım 5: Uygulama Bilgilerini Doldurma

### 5.1 App Information

1. App Store Connect'te uygulamanızı seçin
2. "App Information" sekmesine gidin
3. Doldurulması gerekenler:
   - **Category:** Primary: Business / Secondary: Education (veya uygun kategori)
   - **Privacy Policy URL:** https://kanunasor.com/privacy (veya uygun URL)
   - **Subtitle:** (Opsiyonel) Kısa açıklama

### 5.2 Pricing and Availability

1. "Pricing and Availability" sekmesine gidin
2. **Price:** Free (veya ücretli seçin)
3. **Availability:** Tüm ülkeler (veya seçili ülkeler)

### 5.3 App Privacy

1. "App Privacy" sekmesine gidin
2. "Get Started" butonuna tıklayın
3. Veri toplama durumunu belirtin:
   - WebView uygulaması olduğu için genellikle "We do not collect data" seçeneği uygundur
   - Ancak web sitesi veri topluyorsa bunu belirtmeniz gerekir
4. Gerekli bilgileri doldurun

---

## Adım 6: Uygulama Versiyonu Hazırlama

### 6.1 Version Information

1. Sol menüden "+ Version or Platform" butonuna tıklayın
2. Versiyon numarası girin (örn: 1.0)
3. "Create" butonuna tıklayın

### 6.2 Screenshots Ekleyme

**Gerekli Ekran Görüntüleri:**

- **iPhone 6.7" Display (iPhone 14 Pro Max, 15 Pro Max):**
  - En az 1, en fazla 10 ekran görüntüsü
  - Boyut: 1290 x 2796 piksel

- **iPhone 6.5" Display (iPhone 11 Pro Max, XS Max):**
  - En az 1, en fazla 10 ekran görüntüsü
  - Boyut: 1242 x 2688 piksel

- **iPhone 5.5" Display (iPhone 8 Plus):**
  - Opsiyonel ama önerilir
  - Boyut: 1242 x 2208 piksel

**Ekran Görüntüsü Alma:**

1. Simulator veya gerçek cihazda uygulamayı açın
2. İstediğiniz ekranı gösterin
3. Simulator'da: **⌘+S** (veya Device > Screenshot)
4. Gerçek cihazda: **Power + Volume Up** tuşlarına basın
5. Ekran görüntülerini düzenleyin (gerekirse)
6. App Store Connect'te ilgili boyutlara yükleyin

### 6.3 App Preview Video (Opsiyonel)

- 15-30 saniyelik tanıtım videosu ekleyebilirsiniz
- Zorunlu değildir ama önerilir

### 6.4 Description (Açıklama)

**Türkçe Açıklama Örneği:**

```
KanunaSor ile hukuki sorularınıza anında yanıt bulun!

KanunaSor, hukuki konularda uzman desteği sunan modern bir platformdur. WebView tabanlı uygulamamız sayesinde tüm özelliklere mobil cihazınızdan kolayca erişebilirsiniz.

Özellikler:
• Hukuki sorularınıza hızlı yanıt
• Uzman avukatlarla iletişim
• Dosya yükleme ve indirme
• Offline durum tespiti
• Kullanıcı dostu arayüz

KanunaSor ile hukuki işlemlerinizi kolaylaştırın!
```

**Keywords (Anahtar Kelimeler):**
- hukuk, avukat, yasal danışmanlık, hukuki soru, adalet

**Promotion Text (Opsiyonel):**
- Yeni özellikler veya kampanyalar için kısa metin

### 6.5 Support URL

- **Support URL:** https://kanunasor.com/support (veya uygun URL)
- **Marketing URL:** https://kanunasor.com (opsiyonel)

### 6.6 Version Information

- **What's New in This Version:** İlk sürüm için açıklama
  ```
  KanunaSor'un ilk iOS sürümü!
  
  • WebView tabanlı modern arayüz
  • Dosya yükleme ve indirme desteği
  • Offline durum tespiti
  • Push notification desteği
  ```

### 6.7 Build Yükleme

1. "Build" bölümüne gidin
2. "+" butonuna tıklayın
3. Daha önce yüklediğiniz build'i seçin
4. Build seçildikten sonra "Done" butonuna tıklayın

**Build yoksa:**

1. Xcode Organizer'a dönün
2. Archive'inizi seçin
3. "Distribute App" butonuna tıklayın
4. "App Store Connect" seçin
5. "Upload" seçeneğini seçin
6. "Next" butonlarına tıklayarak ilerleyin
7. "Upload" butonuna tıklayın
8. Upload tamamlanana kadar bekleyin (10-30 dakika sürebilir)
9. App Store Connect'te build'in görünmesi için birkaç dakika bekleyin
10. Sayfayı yenileyin (⌘+R)

---

## Adım 7: İnceleme için Gönderme

### 7.1 Son Kontroller

1. Tüm zorunlu alanların doldurulduğundan emin olun:
   - ✅ Screenshots
   - ✅ Description
   - ✅ Support URL
   - ✅ Privacy Policy URL
   - ✅ Build seçilmiş
   - ✅ App Privacy bilgileri

2. "App Review Information" bölümünü kontrol edin:
   - **Contact Information:** İletişim bilgileriniz
   - **Demo Account:** Gerekirse test hesabı bilgileri
   - **Notes:** Apple'a özel notlar (opsiyonel)

### 7.2 Version Release

1. "Version Release" bölümünde seçim yapın:
   - **Automatically release this version:** Otomatik yayınlama
   - **Manually release this version:** Manuel yayınlama (önerilir)

### 7.3 Export Compliance

1. "Export Compliance" sorularını yanıtlayın:
   - Genellikle "No" seçilir (şifreleme kullanmıyorsanız)
   - Info.plist'te `ITSAppUsesNonExemptEncryption = false` ayarlanmış

### 7.4 Content Rights

1. "Content Rights" bölümünü kontrol edin
2. Uygulamanın içeriğinin size ait olduğunu onaylayın

### 7.5 Advertising Identifier (Opsiyonel)

- Reklam gösteriyorsanız işaretleyin
- WebView uygulaması için genellikle "No" seçilir

### 7.6 Submit for Review

1. Sağ üstteki "Add for Review" veya "Submit for Review" butonuna tıklayın
2. Son onay ekranında bilgileri kontrol edin
3. "Submit" butonuna tıklayın
4. ✅ Uygulamanız inceleme sürecine alındı!

---

## Adım 8: İnceleme Süreci

### 8.1 İnceleme Durumu

App Store Connect'te uygulamanızın durumunu takip edebilirsiniz:

- **Waiting for Review:** İnceleme bekleniyor
- **In Review:** İnceleme sürecinde (1-3 gün)
- **Pending Developer Release:** Onaylandı, yayınlanmayı bekliyor
- **Ready for Sale:** Yayında!
- **Rejected:** Reddedildi (neden belirtilir)

### 8.2 Reddedilme Durumunda

1. App Store Connect'te reddedilme nedenini okuyun
2. Gerekli düzeltmeleri yapın
3. Yeni build yükleyin
4. Tekrar gönderin

---

## Adım 9: Yayınlama

### 9.1 Otomatik Yayınlama

- "Automatically release" seçtiyseniz, onaylandıktan sonra otomatik yayınlanır

### 9.2 Manuel Yayınlama

1. "Pending Developer Release" durumuna geldiğinde
2. "Release This Version" butonuna tıklayın
3. Uygulama birkaç saat içinde App Store'da görünür

---

## Önemli Notlar

### ⚠️ Dikkat Edilmesi Gerekenler

1. **WebView Uygulamaları:** Apple, sadece web sitesini gösteren uygulamaları reddedebilir. Uygulamanızın ek özellikler eklediğinden emin olun (dosya yönetimi, offline durum, push notification vb.)

2. **Privacy Policy:** Mutlaka geçerli bir Privacy Policy URL'i ekleyin

3. **Content Guidelines:** App Store İçerik Kurallarına uygun olduğundan emin olun

4. **Test Account:** Gerekirse Apple'a test hesabı sağlayın

5. **Screenshot Requirements:** Tüm gerekli boyutlarda ekran görüntüleri ekleyin

### 📱 Minimum Gereksinimler

- iOS 13.0+ desteği ✅
- Tüm cihaz boyutları için ekran görüntüleri
- Privacy Policy URL
- Support URL
- App Icon (1024x1024)

### 🔄 Güncelleme Süreci

Yeni versiyon yüklemek için:

1. Xcode'da versiyon numarasını artırın (Info.plist veya Project Settings)
2. Yeni Archive oluşturun
3. App Store Connect'te yeni versiyon oluşturun
4. Yeni build'i yükleyin
5. Değişiklikleri açıklayın
6. Tekrar gönderin

---

## Yardım ve Destek

- **Apple Developer Support:** https://developer.apple.com/support/
- **App Store Review Guidelines:** https://developer.apple.com/app-store/review/guidelines/
- **App Store Connect Help:** https://help.apple.com/app-store-connect/

---

## Hızlı Kontrol Listesi

- [ ] Apple Developer hesabı aktif
- [ ] Bundle ID oluşturuldu (com.kanunasor.app)
- [ ] Xcode'da Team ayarlandı
- [ ] App Icon eklendi (1024x1024)
- [ ] Uygulama test edildi (simulator + gerçek cihaz)
- [ ] Archive oluşturuldu ve validate edildi
- [ ] App Store Connect'te uygulama oluşturuldu
- [ ] Screenshots eklendi (tüm gerekli boyutlar)
- [ ] Description yazıldı
- [ ] Privacy Policy URL eklendi
- [ ] Support URL eklendi
- [ ] Build yüklendi
- [ ] App Privacy bilgileri dolduruldu
- [ ] İnceleme için gönderildi

---

**Başarılar! 🚀**

