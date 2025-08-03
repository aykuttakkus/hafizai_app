# Flip & Match - Technical Architecture Document

## 🏗️ Yazılım Mimarisi

### Genel Mimari Yaklaşımı
- **Pattern:** Clean Architecture + MVVM
- **State Management:** Provider/Riverpod
- **Data Flow:** Unidirectional data flow
- **Dependency Injection:** GetIt/Provider based

### Katman Yapısı

```
📱 Presentation Layer (UI)
    ├── Screens (Ana ekranlar)
    ├── Widgets (Reusable components)
    └── Controllers/Providers (State management)

🧠 Business Logic Layer  
    ├── Use Cases (Business rules)
    ├── Entities (Core models)
    └── Repositories (Abstract interfaces)

💾 Data Layer
    ├── Data Sources (Firebase, Local storage)
    ├── Repositories (Concrete implementations)
    └── DTOs (Data transfer objects)
```

## 📁 Detaylı Dosya Yapısı

```
flip_match/
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_constants.dart          # Oyun sabitleri
│   │   │   ├── animation_constants.dart    # Animasyon timing'leri
│   │   │   └── color_constants.dart        # Renk paleti
│   │   ├── errors/
│   │   │   ├── exceptions.dart             # Custom exception'lar
│   │   │   └── failures.dart               # Hata yönetimi
│   │   ├── utils/
│   │   │   ├── logger.dart                 # Logging utility
│   │   │   ├── validators.dart             # Input validation
│   │   │   └── extensions.dart             # Dart extensions
│   │   └── di/
│   │       └── injection_container.dart    # Dependency injection
│   │
│   ├── data/
│   │   ├── datasources/
│   │   │   ├── local/
│   │   │   │   ├── puzzle_local_datasource.dart
│   │   │   │   ├── settings_local_datasource.dart
│   │   │   │   └── game_cache_datasource.dart
│   │   │   ├── remote/
│   │   │   │   ├── firebase_auth_datasource.dart
│   │   │   │   ├── firestore_datasource.dart
│   │   │   │   └── leaderboard_datasource.dart
│   │   │   └── assets/
│   │   │       └── puzzles.json            # Puzzle tanımları
│   │   ├── models/
│   │   │   ├── dice_model.dart             # Zar data modeli
│   │   │   ├── puzzle_model.dart           # Puzzle data modeli
│   │   │   ├── user_model.dart             # User data modeli
│   │   │   ├── game_session_model.dart     # Game session data
│   │   │   └── leaderboard_model.dart      # Leaderboard data
│   │   └── repositories/
│   │       ├── game_repository_impl.dart   # Game repository implementation
│   │       ├── user_repository_impl.dart   # User repository implementation
│   │       └── audio_repository_impl.dart  # Audio repository implementation
│   │
│   ├── domain/
│   │   ├── entities/
│   │   │   ├── dice.dart                   # Zar entity
│   │   │   ├── puzzle.dart                 # Puzzle entity
│   │   │   ├── user.dart                   # User entity
│   │   │   ├── game_state.dart             # Game state entity
│   │   │   └── leaderboard_entry.dart      # Leaderboard entry entity
│   │   ├── repositories/
│   │   │   ├── game_repository.dart        # Game repository interface
│   │   │   ├── user_repository.dart        # User repository interface
│   │   │   └── audio_repository.dart       # Audio repository interface
│   │   └── usecases/
│   │       ├── game/
│   │       │   ├── start_game.dart         # Oyun başlatma use case
│   │       │   ├── flip_dice.dart          # Zar çevirme use case
│   │       │   ├── rotate_dice.dart        # Zar döndürme use case
│   │       │   ├── check_puzzle_solution.dart  # Çözüm kontrolü
│   │       │   └── use_bonus_view.dart     # Bonus görüntüleme
│   │       ├── user/
│   │       │   ├── register_user.dart      # Kullanıcı kayıt
│   │       │   ├── login_user.dart         # Kullanıcı giriş
│   │       │   └── update_user_stats.dart  # İstatistik güncelleme
│   │       └── leaderboard/
│   │           ├── get_leaderboard.dart    # Liderlik tablosu getir
│   │           └── update_leaderboard.dart # Liderlik tablosu güncelle
│   │
│   ├── presentation/
│   │   ├── screens/
│   │   │   ├── splash/
│   │   │   │   ├── splash_screen.dart      # Splash screen
│   │   │   │   └── splash_provider.dart    # Splash state management
│   │   │   ├── home/
│   │   │   │   ├── home_screen.dart        # Ana menü
│   │   │   │   └── home_provider.dart      # Home state management
│   │   │   ├── game/
│   │   │   │   ├── game_screen.dart        # Oyun ekranı
│   │   │   │   ├── game_provider.dart      # Game state management
│   │   │   │   └── pause_dialog.dart       # Pause menüsü
│   │   │   ├── leaderboard/
│   │   │   │   ├── leaderboard_screen.dart # Liderlik tablosu
│   │   │   │   └── leaderboard_provider.dart
│   │   │   ├── settings/
│   │   │   │   ├── settings_screen.dart    # Ayarlar ekranı
│   │   │   │   └── settings_provider.dart
│   │   │   └── auth/
│   │   │       ├── username_screen.dart    # Kullanıcı adı girişi
│   │   │       └── auth_provider.dart      # Authentication provider
│   │   ├── widgets/
│   │   │   ├── common/
│   │   │   │   ├── app_button.dart         # Custom button widget
│   │   │   │   ├── app_icon.dart           # Custom icon widget
│   │   │   │   ├── loading_widget.dart     # Loading indicator
│   │   │   │   └── error_widget.dart       # Error display widget
│   │   │   ├── game/
│   │   │   │   ├── dice_widget.dart        # Zar widget'ı
│   │   │   │   ├── game_grid.dart          # 5x5 oyun ızgarası
│   │   │   │   ├── timer_widget.dart       # Zamanlayıcı widget
│   │   │   │   ├── flip_button.dart        # Çevirme butonu
│   │   │   │   ├── bonus_view_button.dart  # Bonus görüntüleme butonu
│   │   │   │   ├── reference_pattern.dart  # Hedef desen gösterim
│   │   │   │   └── alert_border.dart       # Son 10sn uyarı çerçevesi
│   │   │   └── animations/
│   │   │       ├── dice_flip_animation.dart    # Zar çevirme animasyonu
│   │   │       ├── dice_rotation_animation.dart # Zar döndürme animasyonu
│   │   │       ├── fade_in_animation.dart      # Fade in animasyonu
│   │   │       └── pulse_animation.dart        # Pulse animasyonu
│   │   └── themes/
│   │       ├── app_theme.dart              # Ana tema tanımı
│   │       ├── app_colors.dart             # Renk tanımları
│   │       └── app_text_styles.dart        # Text stil tanımları
│   │
│   ├── services/
│   │   ├── audio_service.dart              # Müzik ve ses yönetimi
│   │   ├── firebase_service.dart           # Firebase operations
│   │   ├── storage_service.dart            # Local storage operations
│   │   ├── navigation_service.dart         # Navigation management
│   │   └── analytics_service.dart          # Analytics tracking
│   │
│   └── main.dart                          # Ana uygulama giriş noktası
│
├── test/
│   ├── unit/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── dice_test.dart
│   │   │   │   ├── puzzle_test.dart
│   │   │   │   └── user_test.dart
│   │   │   └── usecases/
│   │   │       ├── start_game_test.dart
│   │   │       ├── flip_dice_test.dart
│   │   │       └── check_puzzle_solution_test.dart
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   ├── dice_model_test.dart
│   │   │   │   └── puzzle_model_test.dart
│   │   │   └── repositories/
│   │   │       ├── game_repository_impl_test.dart
│   │   │       └── user_repository_impl_test.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   ├── game_provider_test.dart
│   │       │   └── home_provider_test.dart
│   │       └── widgets/
│   │           ├── dice_widget_test.dart
│   │           └── timer_widget_test.dart
│   ├── widget/
│   │   ├── screens/
│   │   │   ├── home_screen_test.dart
│   │   │   ├── game_screen_test.dart
│   │   │   └── leaderboard_screen_test.dart
│   │   └── widgets/
│   │       ├── game_grid_test.dart
│   │       └── flip_button_test.dart
│   ├── integration/
│   │   ├── game_flow_test.dart
│   │   ├── user_registration_test.dart
│   │   └── leaderboard_test.dart
│   ├── mocks/
│   │   ├── mock_audio_service.dart
│   │   ├── mock_firebase_service.dart
│   │   ├── mock_storage_service.dart
│   │   └── mock_repositories.dart
│   └── fixtures/
│       ├── puzzle_fixtures.dart
│       └── user_fixtures.dart
│
├── integration_test/
│   ├── app_test.dart
│   └── performance_test.dart
│
└── assets/
    ├── audio/
    │   ├── lofi.mp3
    │   ├── techno.mp3
    │   └── synthwave.mp3
    ├── images/
    │   ├── splash/
    │   │   └── bg_splash.png
    │   ├── dice/
    │   │   ├── simple/                     # Basit zar yüzleri (Seviye 1-5)
    │   │   │   ├── face_1_0.png           # Yüz 1, 0° döndürme
    │   │   │   ├── face_1_90.png          # Yüz 1, 90° döndürme
    │   │   │   ├── face_1_180.png         # Yüz 1, 180° döndürme
    │   │   │   ├── face_1_270.png         # Yüz 1, 270° döndürme
    │   │   │   └── ... (tüm yüzler için)
    │   │   └── complex/                    # Karmaşık zar yüzleri (Seviye 6-10)
    │   │       ├── face_1_0.png
    │   │       ├── face_1_90.png
    │   │       └── ... (tüm yüzler için)
    │   └── icons/
    │       ├── ui/
    │       │   ├── play_icon.png
    │       │   ├── settings_icon.png
    │       │   ├── leaderboard_icon.png
    │       │   ├── music_icon.png
    │       │   ├── pause_icon.png
    │       │   ├── flip_icon.png
    │       │   ├── bonus_view_icon.png
    │       │   ├── timer_icon.png
    │       │   ├── resume_icon.png
    │       │   ├── home_icon.png
    │       │   └── retry_icon.png
    │       └── animations/
    │           ├── loading_spinner.gif
    │           └── success_animation.gif
    └── data/
        └── puzzles.json                    # Puzzle tanımları
```

## 🔧 Core Systems

### 1. State Management (Provider/Riverpod)

```dart
// Game Provider Yapısı
class GameProvider extends ChangeNotifier {
  // Game state
  GameState _gameState;
  List<List<Dice>> _gameGrid;
  Puzzle? _currentPuzzle;
  Timer? _gameTimer;
  bool _bonusViewUsed;
  
  // Business logic
  void flipDice(int row, int col);
  void rotateDice(int row, int col);  
  void useBonusView();
  void checkSolution();
  void pauseGame();
  void resumeGame();
}
```

### 2. Animation System

```dart
// Animation Constants
class AnimationConstants {
  static const Duration DICE_FLIP_DURATION = Duration(milliseconds: 200);
  static const Duration DICE_ROTATION_DURATION = Duration(milliseconds: 300);
  static const Duration BONUS_VIEW_DURATION = Duration(seconds: 5);
  static const Duration TIMER_ALERT_BLINK = Duration(milliseconds: 500);
  
  static const Curve DICE_ANIMATION_CURVE = Curves.easeInOut;
  static const Curve ALERT_BLINK_CURVE = Curves.elasticInOut;
}
```

### 3. Data Persistence

```dart
// Firebase Schema
class FirebaseCollections {
  static const String USERS = 'users';
  static const String LEADERBOARD = 'leaderboard';
  static const String GAME_SESSIONS = 'game_sessions';
}

// User Document Structure
class UserModel {
  final String userId;
  final String username;
  final DateTime createdAt;
  final int totalGameTime;  // milliseconds
  final int currentLevel;
  final bool bonusViewUsed;
  final int gamesPlayed;
  final List<int> completedLevels;
}
```

## 🎮 Game Logic Architecture

### 1. Dice System

```dart
class Dice {
  final int face;        // 1-4 arası yüz numarası
  final int rotation;    // 0°, 90°, 180°, 270°
  final DiceType type;   // Simple, Complex
  
  Dice copyWith({int? face, int? rotation});
  String get imagePath; // Asset path builder
}

enum DiceType { simple, complex }
```

### 2. Puzzle System

```dart
class Puzzle {
  final String id;
  final int level;
  final List<List<int>> targetGrid;      // Hedef yüz konfigürasyonu
  final List<List<int>> targetRotations; // Hedef rotasyon konfigürasyonu
  final DiceType diceType;
  
  bool checkSolution(List<List<Dice>> currentGrid);
}
```

### 3. Game Flow Controller

```dart
class GameFlowController {
  // Seviye başlatma
  Future<void> startLevel(int level);
  
  // Puzzle seçimi (rastgele)
  Puzzle selectRandomPuzzle(int level);
  
  // Oyun bitişi kontrolü
  void checkGameEnd();
  
  // Seviye geçişi
  void proceedToNextLevel();
}
```

## 🔐 Security & Performance

### Security Measures
- **Firebase Rules:** Authenticated users only
- **Input Validation:** Username uniqueness kontrolü
- **Data Sanitization:** XSS prevention
- **Rate Limiting:** API call limits

### Performance Optimizations
- **Image Caching:** Dice assets preloading
- **Memory Management:** Widget disposal
- **Animation Optimization:** GPU rendering
- **Bundle Size:** Asset compression

## 📊 Analytics & Monitoring

### Tracking Events
```dart
enum AnalyticsEvent {
  GAME_STARTED,
  LEVEL_COMPLETED,
  DICE_FLIPPED,
  DICE_ROTATED,
  BONUS_VIEW_USED,
  GAME_PAUSED,
  MUSIC_TOGGLED,
  USER_REGISTERED
}
```

### Performance Metrics
- App launch time
- Frame rendering time
- Memory usage
- Battery consumption
- Network latency

---

**Mimari Review:** Quarterly  
**Performance Review:** Monthly  
**Security Audit:** Bi-annual 