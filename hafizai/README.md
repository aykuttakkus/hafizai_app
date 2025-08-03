# 🎲 Hafizai - Memory Game

[![Flutter](https://img.shields.io/badge/Flutter-3.8.1-blue.svg)](https://flutter.dev/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-blue.svg)](https://flutter.dev/)

**Hafızanı test et, hızını kanıtla!** 5x5 ızgarada zarları manipüle ederek hedef desenleri oluştur.

## 📱 Screenshots

<div align="center">
  <img src="assets/images/splash/bg_splash.png" width="200" alt="Hafizai Splash Screen">
  <p><em>Hafizai Memory Game</em></p>
</div>

## 🎯 Features

- **10 Progressive Levels** - Her seviye artan zorlukta
- **Memory Challenge** - Level 6-10'da hedef desenler sadece 20 saniye görünür
- **Bonus View** - Level 6-10'da 10 saniye ek görüntüleme hakkı
- **Multiple Platforms** - Android, iOS, Web, Desktop desteği
- **Audio Support** - Müzik ve ses efektleri
- **Progress Tracking** - Seviye ilerleme takibi
- **Leaderboard** - En iyi oyuncular listesi

## 🎮 Game Mechanics

### Level 1-5 (Basit Seviyeler)
- Hedef desenler sürekli görünür
- 4 farklı zar yüzü (Siyah, Beyaz+Nokta, Çapraz, Beyaz)
- Temel hafıza ve dikkat becerileri

### Level 6-10 (İleri Seviyeler)
- Hedef desenler 20 saniye görünür, sonra kaybolur
- Bonus view ile 10 saniye ek görüntüleme
- Karmaşık desenler ve rotasyonlar
- Gelişmiş hafıza testi

## 🚀 Getting Started

### Prerequisites

- [Flutter](https://flutter.dev/docs/get-started/install) (3.8.1 or higher)
- [Dart](https://dart.dev/get-dart) (3.0.0 or higher)
- Android Studio / VS Code / Any IDE

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/hafizai.git
   cd hafizai
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Building for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## 🏗️ Project Structure

```
hafizai/
├── lib/
│   ├── core/           # Constants, colors, themes
│   ├── data/           # Models, repositories
│   ├── domain/         # Entities, use cases
│   ├── presentation/   # UI screens and widgets
│   └── services/       # Audio, progress, user services
├── assets/
│   ├── audio/          # Game audio files
│   ├── icons/          # App icons
│   └── images/         # Game images and UI
└── test/               # Unit and widget tests
```

## 🎨 Technologies Used

- **Flutter** - Cross-platform UI framework
- **Provider** - State management
- **Shared Preferences** - Local data storage
- **Audio Players** - Sound and music
- **Flutter SVG** - Vector graphics support

## 🧪 Testing

Run the test suite:
```bash
flutter test
```

Run specific test files:
```bash
flutter test test/level_selection_test.dart
flutter test test/screens/auth/username_screen_test.dart
flutter test test/services/user_service_test.dart
```

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```
3. **Make your changes**
4. **Add tests** for new functionality
5. **Commit your changes**
   ```bash
   git commit -m 'Add amazing feature'
   ```
6. **Push to the branch**
   ```bash
   git push origin feature/amazing-feature
   ```
7. **Open a Pull Request**

### Development Guidelines

- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Write meaningful commit messages
- Add tests for new features
- Update documentation when needed

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- All contributors and testers
- Open source community

## 📞 Contact

- **GitHub Issues**: [Report a bug](https://github.com/yourusername/hafizai/issues)
- **Email**: your.email@example.com
- **LinkedIn**: [Your LinkedIn Profile](https://linkedin.com/in/yourprofile)

---

<div align="center">
  <p>Made with ❤️ by [Your Name]</p>
  <p>⭐ Star this repository if you found it helpful!</p>
</div>
