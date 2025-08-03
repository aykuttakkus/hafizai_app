# 🎮 Flip & Match - Flutter Puzzle Game

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.x-green.svg)](https://dart.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-Enabled-orange.svg)](https://firebase.google.com/)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-lightgrey.svg)]()

> Minimal, yüksek zorluk seviyeli hafıza ve dikkat oyunu. 5x5 ızgarada zarları çevir, döndür ve hedef deseni oluştur!

## 📋 Proje Dokümantasyonu

Bu proje kapsamlı dokümantasyon ile gelir:

- **[PRD.md](PRD.md)** - Product Requirements Document (Ana gereksinimler)
- **[TECHNICAL_ARCHITECTURE.md](TECHNICAL_ARCHITECTURE.md)** - Yazılım mimarisi ve teknik detaylar
- **[TESTING_STRATEGY.md](TESTING_STRATEGY.md)** - Test stratejisi ve kalite güvencesi
- **[DATA_SPECIFICATIONS.md](DATA_SPECIFICATIONS.md)** - Veri şemaları ve asset spesifikasyonları

## 🎯 Oyun Özeti

**Flip & Match**, oyuncuların 5x5'lik bir ızgarada zarları manipüle ederek verilen referans desenleri oluşturmaya çalıştığı bulmaca oyunudur.

### 🎮 Ana Özellikler

- **10 Progresif Seviye:** Basit desenlerden karmaşık hafıza zorluluklarına
- **Çift Zar Mekaniği:** Normal tıklama (yüz değiştir) + Uzun basma (döndür)
- **Zamana Karşı Yarış:** Seviye bazlı azalan süre limitleri
- **Hafıza Zorluğu:** 6-10. seviyelerde hedef desen kaybolur
- **Bonus Sistem:** Tek kullanımlık "Ekstra Görüntüleme" hakkı
- **Global Liderlik:** Firebase ile gerçek zamanlı skor tablosu

### 🎨 Tasarım Prensipleri

- **Tamamen İkon Tabanlı:** Evrensel, yazısız arayüz
- **Minimalist UI:** Antrasit arka plan (#434854) + siyah-beyaz zarlar  
- **Smooth Animasyonlar:** 60fps zar geçişleri ve döndürme efektleri
- **Responsive Design:** Tüm ekran boyutlarında uyumlu

## 🏗️ Teknik Stack

```yaml
Framework: Flutter 3.x
Language: Dart 3.x
State Management: Provider/Riverpod
Backend: Firebase (Auth, Firestore)
Audio: flutter_sound
Testing: flutter_test + integration_test
Architecture: Clean Architecture + MVVM
```

## 📁 Proje Yapısı

```
flip_match/
├── lib/
│   ├── core/           # Sabitler, yardımcılar, DI
│   ├── data/           # Veri kaynakları, modeller, repolar
│   ├── domain/         # Business logic, entities, use cases
│   ├── presentation/   # UI, screens, widgets, providers
│   └── services/       # Harici servisler (audio, firebase)
├── test/               # Unit, widget, integration testler
├── assets/             # Görseller, ses dosyaları, data
└── docs/               # Ek dokümantasyon
```

## 🚀 Kurulum ve Çalıştırma

### Önkoşullar

```bash
# Flutter SDK kurulumu gerekli
flutter --version  # >=3.0.0 olmalı

# Firebase CLI (opsiyonel, deployment için)
npm install -g firebase-tools
```

### Proje Kurulumu

```bash
# Repo'yu klonla
git clone <repo-url>
cd flip_match

# Dependencies yükle
flutter pub get

# Firebase konfigürasyonu (gerekirse)
flutterfire configure

# Testleri çalıştır
flutter test

# Uygulamayı çalıştır
flutter run
```

### Geliştirme Komutları

```bash
# Test suite'i çalıştır
flutter test --coverage

# Widget testleri
flutter test test/widget/

# Integration testleri
flutter test integration_test/

# Performance analizi
flutter test integration_test/performance_test.dart --verbose

# Build (release)
flutter build apk --release
flutter build ios --release
```

## 🧪 Test Stratejisi

### Test Piramidi
- **Unit Tests (60%):** Core business logic
- **Widget Tests (30%):** UI component testing  
- **Integration Tests (10%):** Full user workflows

### Coverage Hedefleri
- **Overall Coverage:** >85%
- **Critical Paths:** 100%
- **Performance Tests:** >95%

### Çalıştırma
```bash
# Hızlı unit test döngüsü
flutter test test/unit/ --watch

# Coverage raporu
flutter test --coverage && genhtml coverage/lcov.info

# Specific test kategorisi
flutter test test/widget/game/dice_widget_test.dart
```

## 📊 Performans Benchmarkları

```dart
// Hedef performans metrikleri
App Startup: <3 saniye
Dice Animation: 200ms
Memory Usage: <100MB
Frame Rate: 60fps sabit
Battery Impact: Minimal
```

## 🎨 Asset Gereksinimleri

### Zar Görselleri
- **Basit Zarlar:** 4 yüz × 4 rotasyon = 16 PNG (Seviye 1-5)
- **Karmaşık Zarlar:** 4 yüz × 4 rotasyon = 16 PNG (Seviye 6-10)
- **Boyut:** 32×32px, PNG24, şeffaf arka plan

### UI İkonları
- **Ana Menü:** Play, Settings, Leaderboard, Music toggle
- **Oyun İçi:** Pause, Flip, Bonus View, Timer
- **Boyut:** 24×24px (temel), siyah-beyaz, şeffaf arka plan

### Ses Dosyaları
- **Müzikler:** lofi.mp3, techno.mp3, synthwave.mp3
- **Format:** 128kbps MP3, 3-5 dakika loop

## 🔐 Firebase Konfigürasyonu

### Gerekli Servisler
```yaml
Authentication: Anonim kullanıcı girişi
Firestore: User profiles, leaderboard, game sessions
Analytics: Oyun metrikleri tracking
```

### Güvenlik Kuralları
```javascript
// Firestore rules örneği
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /leaderboard/{entryId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.auth.uid == resource.data.userId;
    }
  }
}
```

## 🏆 Geliştirme Milestones

### Phase 1: Core Game (Hafta 1-2) ✅
- [x] Zar sistemi ve animasyonlar
- [x] 5x5 izgara implementasyonu  
- [x] Temel oyun logic'i
- [x] Basit zar tipleri

### Phase 2: Advanced Features (Hafta 3-4) 🚧
- [ ] Karmaşık zar tipleri
- [ ] Timer ve UI sistemleri
- [ ] Bonus görüntüleme özelliği
- [ ] Müzik entegrasyonu

### Phase 3: Backend Integration (Hafta 5-6) ⏳
- [ ] Firebase Authentication
- [ ] Kullanıcı kayıt sistemi
- [ ] Liderlik tablosu
- [ ] Data persistence

### Phase 4: Polish & Testing (Hafta 7-8) ⏳
- [ ] UI/UX refinement
- [ ] Comprehensive testing
- [ ] Performance optimization
- [ ] Store deployment preparation

## 🤝 Katkıda Bulunma

### Development Workflow
1. **Fork** repository'yi
2. **Feature branch** oluştur (`git checkout -b feature/amazing-feature`)
3. **Test** yaz ve çalıştır
4. **Commit** yap (`git commit -m 'Add amazing feature'`)
5. **Push** et (`git push origin feature/amazing-feature`)
6. **Pull Request** aç

### Code Standards
- **Lint:** `flutter analyze` clean olmalı
- **Format:** `dart format .` kullan
- **Tests:** Yeni özellikler test coverage gerektirir
- **Documentation:** Public API'ler dokümante edilmeli

## 📄 Lisans

Bu proje [MIT License](LICENSE) altında lisanslanmıştır.

## 📞 İletişim & Destek

- **Proje Sahibi:** Development Team
- **Email:** team@flipmatch.app
- **Issues:** GitHub Issues kullanın
- **Docs:** Wiki bölümüne bakın

---

**Made with ❤️ using Flutter**

> "Hafızanı test et, hızını kanıtla, liderlik tablosunu domine et!" 🏆 