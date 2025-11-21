# KanunaSor iOS Uygulaması

KanunaSor web sitesini (https://kanunasor.com) iOS uygulaması olarak sunan WebView tabanlı bir uygulamadır.

## Özellikler

- ✅ WebView ile https://kanunasor.com sitesine erişim
- ✅ Fotoğraf ve dosya seçme izinleri
- ✅ Dosya kaydetme izinleri
- ✅ Push notification desteği
- ✅ Deep linking desteği (kanunasor://)
- ✅ Offline durumu tespiti ve kullanıcı bildirimi
- ✅ Geri butonu ile web sayfasında geri gitme (swipe gesture)
- ✅ iOS 13+ desteği

## Gereksinimler

- Xcode 15.0 veya üzeri
- iOS 13.0 veya üzeri
- macOS (Xcode için)

## Kurulum

1. Projeyi Xcode'da açın:
   ```bash
   open KanunaSor.xcodeproj
   ```

2. Bundle Identifier'ı kontrol edin:
   - Proje ayarlarında `com.kanunasor.app` olarak ayarlanmıştır
   - Apple Developer hesabınızla eşleştirmek için gerekirse değiştirin

3. Development Team seçin:
   - Xcode'da proje ayarlarından "Signing & Capabilities" bölümüne gidin
   - "Team" dropdown'ından Apple Developer hesabınızı seçin

4. App Icon ekleyin:
   - `KanunaSor/Assets.xcassets/AppIcon.appiconset/` klasörüne app icon görsellerini ekleyin
   - Gerekli boyutlar:
     - 20x20 (@2x, @3x)
     - 29x29 (@2x, @3x)
     - 40x40 (@2x, @3x)
     - 60x60 (@2x, @3x)
     - 76x76 (@2x) - iPad
     - 83.5x83.5 (@2x) - iPad Pro
     - 1024x1024 (App Store)

5. Launch Image ekleyin:
   - `KanunaSor/Assets.xcassets/LaunchImage.imageset/` klasörüne launch image görsellerini ekleyin
   - Gerekli boyutlar: 1x, 2x, 3x

6. Build ve Run:
   - Xcode'da ⌘+R tuşlarına basarak uygulamayı çalıştırın

## App Store'a Yükleme

1. **Archive oluşturun:**
   - Xcode menüsünden Product > Archive seçin
   - Archive tamamlandıktan sonra "Distribute App" butonuna tıklayın

2. **App Store Connect'e yükleyin:**
   - "App Store Connect" seçeneğini seçin
   - Gerekli bilgileri doldurun ve yükleyin

3. **App Store Connect'te tamamlayın:**
   - App Store Connect'te uygulama bilgilerini doldurun
   - Ekran görüntüleri, açıklama vb. ekleyin
   - İnceleme için gönderin

## İzinler

Uygulama aşağıdaki izinleri kullanır:

- **NSPhotoLibraryUsageDescription**: Fotoğraf kütüphanesinden dosya seçme
- **NSPhotoLibraryAddUsageDescription**: Fotoğraf kütüphanesine dosya kaydetme
- **NSCameraUsageDescription**: Kamera ile fotoğraf çekme
- **NSMicrophoneUsageDescription**: Video kayıtları için mikrofon
- **NSDocumentsFolderUsageDescription**: Belgeler klasörüne erişim
- **NSDownloadsFolderUsageDescription**: İndirmeler klasörüne erişim

## Deep Linking

Uygulama `kanunasor://` URL scheme'ini destekler. Deep link örnekleri:

```
kanunasor://
kanunasor://chat
kanunasor://profile
```

## Push Notifications

Push notification desteği eklenmiştir. Backend entegrasyonu için:

1. Apple Developer Portal'da Push Notification sertifikası oluşturun
2. Backend'inize device token'ı gönderin
3. Backend'den push notification gönderin

## Sorun Giderme

### Build hataları
- Xcode'u güncelleyin
- Derived Data'yı temizleyin: Product > Clean Build Folder (⇧⌘K)

### İzin sorunları
- Info.plist dosyasında tüm izin açıklamalarının mevcut olduğundan emin olun
- Simulator'da bazı izinler çalışmayabilir, gerçek cihazda test edin

### WebView yüklenmiyor
- İnternet bağlantısını kontrol edin
- HTTPS sertifikasının geçerli olduğundan emin olun

## Lisans

Bu proje KanunaSor için özel olarak geliştirilmiştir.

