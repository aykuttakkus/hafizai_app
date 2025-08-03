# Flip & Match - Product Requirements Document (PRD)

## 📋 Ürün Özeti

**Proje Adı:** Flip & Match  
**Platform:** Flutter (iOS/Android)  
**Tür:** Tek oyunculu bulmaca oyunu  
**Hedef Kitle:** Görsel hafıza ve hızlı düşünme seven oyuncular  
**Zorluk Seviyesi:** Yüksek zorluk, progresif artış

### Konsept
Oyuncular 5x5'lik ızgarada zarları çevirerek ve döndürerek, verilen referans deseni oluşturmaya çalışır. Oyun görsel hafıza, dikkat ve baskı altında hızlı karar verme becerilerini test eder.

## 🎯 Temel Özellikler

### 1. Oyun Mekaniği
- **Izgara Boyutu:** Sabit 5x5 (25 kutu)
- **Zar Sistemı:** Her zar 4 farklı yüze sahip
- **Seviye Yapısı:** 10 seviye (1-5: Basit, 6-10: Zor)
- **Zaman Baskısı:** Seviye bazlı azalan süre limitleri

### 2. Zar Etkileşimleri
- **Normal Tıklama:** Yüz değiştirme (1→2→3→4→1)
- **Uzun Basma:** Sadece döndürme + "son seçili zar" işaretleme
- **Çevirme İkonu (🔄):** Son seçili zarı 90° döndürme

### 3. Seviye Progression
| Seviye | Bulmaca Sayısı | Süre (sn) | Desen Görünürlüğü | Zar Tipi |
|--------|----------------|-----------|------------------|----------|
| 1-5    | 5              | 70-50     | Sürekli          | Basit    |
| 6-10   | 10             | 45-25     | İlk 10sn         | Karmaşık |

### 4. Bonus Özellikler
- **Ekstra Görüntüleme (👁️):** Oyun boyunca 1 kez, 5sn hedef desen gösterme
- **Müzik Sistemi:** Otomatik rastgele müzik (lofi/techno/synthwave)
- **Liderlik Tablosu:** En kısa toplam süre rekoru

## 🎨 UI/UX Tasarım Prensipleri

### Görsel Tasarım
- **Tamamen İkon Tabanlı:** Yazısız, evrensel ikonlar
- **Renk Paleti:** Antrasit arka plan (#434854), siyah-beyaz zarlar
- **Tasarım Dili:** Minimalist, modern, flat design
- **Animasyonlar:** Smooth zar geçişleri ve döndürme efektleri

### Ekran Akışları

#### Ana Menü
```
⚙️ Ayarlar    🎵 Müzik    🏆 Liderlik
           🎮 Play (Başla)
```

#### Oyun Ekranı
```
⏸️ Pause       👁️ Bonus      ⏱️ Timer
      [5x5 Puzzle Grid]
   [Hedef Desen Önizlemi]
         🔄 Çevirme
```

#### Pause Menüsü
```
         ⏸️ Pause Menü
       ▶️ Devam Et
       🔙 Ana Menüye Dön
       🎵 Müzik Toggle
```

## 🔧 Teknik Gereksinimler

### Platform ve Teknoloji
- **Framework:** Flutter 3.x
- **State Management:** Provider/Riverpod
- **Backend:** Firebase (Authentication, Firestore)
- **Ses:** flutter_sound
- **Test:** flutter_test + integration_test

### Performans Hedefleri
- **Startup Time:** <3 saniye
- **Animasyon FPS:** 60fps sabit
- **Memory Usage:** <100MB RAM
- **Battery Usage:** Düşük tüketim

### Güvenlik ve Veri
- **Kullanıcı Verisi:** Firebase Authentication
- **Offline Mod:** Local storage desteği
- **Data Sync:** Real-time leaderboard

## 📊 Başarı Metrikleri

### Oyun Metrikleri
- **Tamamlanma Oranı:** Seviye başına %completion
- **Ortalama Oyun Süresi:** Seviye bazında
- **Bonus Kullanım Oranı:** 👁️ özelliği kullanım sıklığı
- **Retention Rate:** 1-7-30 günlük geri dönüş

### Teknik Metrikleri
- **Crash Rate:** <1%
- **Load Time:** Ana menü <2sn
- **Battery Impact:** <5% background usage

## 🚀 Geliştirme Roadmap

### Milestone 1: Core Game (Hafta 1-2)
- [ ] Zar sistemi ve animasyonlar
- [ ] 5x5 izgara implementasyonu
- [ ] Temel oyun logic'i
- [ ] Basit zar tipleri (Seviye 1-5)

### Milestone 2: Advanced Features (Hafta 3-4)
- [ ] Karmaşık zar tipleri (Seviye 6-10)
- [ ] Timer ve UI sistemleri
- [ ] Bonus görüntüleme özelliği
- [ ] Müzik entegrasyonu

### Milestone 3: Backend Integration (Hafta 5-6)
- [ ] Firebase Authentication
- [ ] Kullanıcı kayıt sistemi
- [ ] Liderlik tablosu
- [ ] Data persistence

### Milestone 4: Polish & Testing (Hafta 7-8)
- [ ] UI/UX refinement
- [ ] Comprehensive testing
- [ ] Performance optimization
- [ ] Store deployment prep

## 📱 Platform Özel Gereksinimler

### iOS
- **Minimum Version:** iOS 12.0+
- **Permissions:** Network access
- **App Store Guidelines:** Oyun kategorisi compliance

### Android
- **Minimum SDK:** API 21 (Android 5.0)
- **Permissions:** INTERNET, WAKE_LOCK
- **Google Play:** ESRB rating consideration

## 🎯 Risk Analizi

### Yüksek Risk
- **Puzzle Zorluğu:** Çok zor/kolay olma riski
- **Performance:** Zar animasyonlarında lag
- **User Retention:** Başlangıç learning curve

### Orta Risk
- **Firebase Costs:** Kullanıcı artışıyla maliyet
- **Platform Differences:** iOS/Android görsel farklılıklar
- **Music Licensing:** Telif hakkı sorunları

### Düşük Risk
- **UI Compatibility:** Farklı ekran boyutları
- **Network Issues:** Offline graceful handling

## 📋 Kabul Kriterleri

### Minimum Viable Product (MVP)
- ✅ 10 seviye oynanabilir
- ✅ Zar mekaniği çalışıyor
- ✅ Timer sistemi aktif
- ✅ Basit liderlik tablosu
- ✅ Müzik sistemi çalışıyor

### Launch Ready
- ✅ Tüm animasyonlar smooth
- ✅ Firebase integration complete
- ✅ Comprehensive testing done
- ✅ Performance optimized
- ✅ Store assets hazır

---

**Son Güncelleme:** 2024  
**Proje Sahibi:** Development Team  
**Review:** Gerekli 