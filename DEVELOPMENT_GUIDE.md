# Flip & Match - Development Guide

## 🚀 Quick Start Commands

### İlk Kurulum
```bash
# Repository klonla
git clone <repo-url>
cd flip_match

# Flutter dependencies
flutter pub get

# Test kurulumu doğrula
flutter test --help

# Emulator/device kontrol
flutter devices

# İlk çalıştırma
flutter run --debug
```

### Daily Development Workflow
```bash
# 1. Code değişikliklerinden önce
flutter analyze                     # Linting check
dart format .                       # Code formatting
flutter test test/unit/ --watch     # Background tests

# 2. Feature development
flutter run --hot-reload           # Development with hot reload
flutter test test/widget/           # Widget tests during development  

# 3. Pre-commit checks
flutter test --coverage            # Full test suite
flutter build apk --debug          # Build verification
```

## 🧪 Testing Commands

### Unit Tests
```bash
# Tüm unit testler
flutter test test/unit/

# Specific domain tests
flutter test test/unit/domain/entities/
flutter test test/unit/domain/usecases/

# Watch mode (development)
flutter test test/unit/ --watch

# Coverage raporu
flutter test test/unit/ --coverage
```

### Widget Tests
```bash
# Tüm widget testler  
flutter test test/widget/

# Game widget testleri
flutter test test/widget/game/

# Screen testleri
flutter test test/widget/screens/

# Specific widget test
flutter test test/widget/game/dice_widget_test.dart
```

### Integration Tests
```bash
# Tam integration test suite
flutter test integration_test/

# Performance testler
flutter test integration_test/performance_test.dart --verbose

# Platform specific
flutter test integration_test/ --device-id=ios_simulator
flutter test integration_test/ --device-id=android_emulator

# Background'da çalışan testler
flutter test integration_test/ --dart-define=BACKGROUND_TEST=true
```

### Coverage Analysis
```bash
# Coverage raporu oluştur
flutter test --coverage

# HTML coverage raporu
genhtml coverage/lcov.info -o coverage/html

# Coverage threshold check
flutter test --coverage --coverage-path=coverage/lcov.info --min-coverage=85
```

## 🔧 Build Commands

### Debug Builds
```bash
# Android debug
flutter build apk --debug

# iOS debug (Mac required)
flutter build ios --debug

# Web debug
flutter build web --debug
```

### Release Builds
```bash
# Android release
flutter build apk --release --obfuscate --split-debug-info=debug-symbols/

# Android bundle (Play Store)
flutter build appbundle --release --obfuscate --split-debug-info=debug-symbols/

# iOS release (Mac required)  
flutter build ios --release

# Web release
flutter build web --release --web-renderer canvaskit
```

### Build Analysis
```bash
# Bundle size analysis
flutter build apk --analyze-size
flutter build appbundle --analyze-size

# Performance profiling
flutter build apk --profile
flutter run --profile --trace-startup
```

## 📊 Performance & Debugging

### Performance Monitoring
```bash
# Performance overlay
flutter run --enable-software-rendering

# Memory usage tracking
flutter run --trace-startup --profile

# Frame rendering analysis
flutter run --trace-skia

# Network debugging
flutter run --verbose-logging
```

### Debug Tools
```bash
# Flutter Inspector
flutter run --debug
# Sonra 'w' basarak browser'da inspector'ı aç

# Observatory debugging
flutter run --debug --observatory-port=8080

# Log output
flutter logs

# Clear build cache
flutter clean && flutter pub get
```

## 📱 Device & Emulator Management

### Cihaz Kontrolü
```bash
# Bağlı cihazları listele
flutter devices

# Emulator başlat
flutter emulators
flutter emulators --launch <emulator_id>

# Specific device'da çalıştır
flutter run -d <device_id>

# Hot restart
# Uygulama çalışırken 'R' tuşu

# Hot reload
# Uygulama çalışırken 'r' tuşu
```

### Multi-Device Testing
```bash
# İOS simulator
open -a Simulator
flutter run -d "iPhone 14"

# Android emulator
$ANDROID_HOME/emulator/emulator -avd <avd_name>
flutter run -d "Pixel_6_API_33"

# Chrome web testing
flutter run -d chrome --web-port=8080
```

## 🔄 Git Workflow

### Feature Development
```bash
# Yeni feature branch
git checkout -b feature/dice-rotation-animation

# Development cycle
git add .
git commit -m "feat: Add dice rotation animation

- Implement 90° rotation with smooth animation
- Add rotation state management  
- Update tests for rotation logic"

# Push ve PR
git push origin feature/dice-rotation-animation
# GitHub'da PR oluştur
```

### Commit Message Convention
```bash
# Types: feat, fix, docs, style, refactor, test, chore

feat: Add bonus view feature
fix: Resolve timer reset bug  
docs: Update API documentation
style: Format code with dart format
refactor: Extract game logic to separate service
test: Add unit tests for dice model
chore: Update dependencies
```

## 🧩 Asset Management

### Asset Commands
```bash
# Asset validation
flutter pub get                    # pubspec.yaml assets check

# Image compression (manual)
# Use tools like TinyPNG for dice images

# Asset generation (if using build_runner)
flutter pub run build_runner build

# Clean asset cache
flutter clean
```

### Asset Organization
```bash
assets/
├── images/dice/simple/           # 32x32 PNG dice faces  
├── images/dice/complex/          # 32x32 PNG complex patterns
├── images/ui/icons/              # 24x24 PNG UI icons
├── audio/                        # 128kbps MP3 music files
└── data/puzzles.json            # Game puzzle definitions
```

## 📋 Code Quality

### Linting & Formatting
```bash
# Dart analyzer
flutter analyze

# Auto-format
dart format .
dart format lib/ test/

# Specific file format
dart format lib/presentation/screens/game_screen.dart

# Fix lint issues
dart fix --apply
```

### Code Metrics
```bash
# Lines of code
find lib -name "*.dart" | xargs wc -l

# Complexity analysis (if using dart_code_metrics)
flutter pub run dart_code_metrics:metrics analyze lib

# Dependency analysis
flutter pub deps
flutter pub outdated
```

## 🔧 Debugging Common Issues

### Build Issues
```bash
# Clean build
flutter clean
flutter pub get
flutter run

# Gradle issues (Android)
cd android && ./gradlew clean && cd ..
flutter clean && flutter pub get

# Pod issues (iOS)
cd ios && pod deintegrate && pod install && cd ..
flutter clean && flutter pub get

# Permission issues
flutter doctor --verbose
flutter config --enable-web # if needed
```

### Performance Issues  
```bash
# Memory leaks
flutter run --profile --trace-startup

# Slow animations
flutter run --trace-skia

# Large bundle size
flutter build apk --analyze-size
flutter build appbundle --analyze-size --target-platform android-arm64
```

### Test Issues
```bash
# Test dependencies
flutter pub get
flutter test --help

# Individual test debug
flutter test test/unit/domain/entities/dice_test.dart --verbose

# Test cache clear
flutter test --clear-cache
rm -rf .dart_tool/test/
```

## 📦 Dependencies Management

### Package Commands
```bash
# Add new package
flutter pub add provider
flutter pub add firebase_core --dev

# Remove package  
flutter pub remove package_name

# Update packages
flutter pub upgrade
flutter pub upgrade --major-versions

# Dependency analysis
flutter pub deps
flutter pub outdated
```

### Version Management
```bash
# Flutter version check
flutter --version
flutter channel stable
flutter upgrade

# Dart version
dart --version

# Lock dependencies
flutter pub deps > dependencies_lock.txt
```

## 🚀 Deployment

### Pre-deployment Checklist
```bash
# 1. Full test suite
flutter test --coverage

# 2. Build verification  
flutter build apk --release
flutter build appbundle --release

# 3. Performance check
flutter test integration_test/performance_test.dart

# 4. Assets validation
ls -la assets/images/dice/simple/    # 16 files
ls -la assets/images/dice/complex/   # 16 files  
ls -la assets/images/ui/icons/       # 11 files

# 5. Security check
flutter analyze --fatal-infos
```

### Store Preparation
```bash
# Android release signing
flutter build appbundle --release

# iOS archive (Mac only)
flutter build ipa --release

# Version bump
# Update pubspec.yaml version: 1.0.0+1 -> 1.0.1+2
```

---

**Happy Coding! 🎮**

> Consistent testing, clean code, smooth workflows = Better games! 