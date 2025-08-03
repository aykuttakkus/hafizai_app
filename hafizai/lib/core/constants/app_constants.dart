/// Hafizai oyunu için temel sabitler
class AppConstants {
  // Uygulama Bilgileri
  static const String appName = 'Hafizai';
  static const String appVersion = '1.0.0';
  static const String appDescription = 
      'Hafızanı test et, hızını kanıtla! 5x5 ızgarada zarları manipüle ederek hedef desenleri oluştur.';

  // Oyun Sabitleri
  static const int gridSize = 5; // 5x5 izgara
  static const int totalLevels = 10;
  static const int diceFaces = 4; // Her zar 4 yüzlü
  static const List<int> diceRotations = [0, 90, 180, 270]; // Döndürme açıları

  // Seviye Bilgileri
  static const Map<int, int> levelTimeLimits = {
    1: 70, 2: 65, 3: 60, 4: 55, 5: 50, // Basit seviyeler
    6: 45, 7: 40, 8: 35, 9: 30, 10: 25, // Zor seviyeler
  };

  static const Map<int, int> levelPuzzleCounts = {
    1: 5, 2: 5, 3: 5, 4: 5, 5: 5, // Basit seviyeler
    6: 10, 7: 10, 8: 10, 9: 10, 10: 10, // Zor seviyeler  
  };

  // Özellik Ayarları
  static const int patternShowTimeSeconds = 10; // Seviye 6-10 için
  static const int bonusViewDurationSeconds = 10;
  static const int lastSecondsWarning = 10; // Son 10 saniye uyarısı

  // Asset Paths
  static const String simpleDiceBasePath = 'assets/images/dice/simple/';
  static const String complexDiceBasePath = 'assets/images/dice/complex/';
  static const String svgIconsBasePath = 'assets/icons/';

  static const String puzzleDataPath = 'assets/data/puzzles.json';

  // SVG İkon Dosyaları  
  static const Map<String, String> iconPaths = {
    'play': '${svgIconsBasePath}play_icon.svg',
    'settings': '${svgIconsBasePath}settings_icon.svg',
    'leaderboard': '${svgIconsBasePath}leaderboard_icon.svg',
    'music': '${svgIconsBasePath}music_icon.svg',

    'pause': '${svgIconsBasePath}pause_icon.svg',
    'flip': '${svgIconsBasePath}flip_icon.svg',
    'bonusView': '${svgIconsBasePath}bonus_view_icon.svg',
    'timer': '${svgIconsBasePath}timer_icon.svg',
    'resume': '${svgIconsBasePath}resume_icon.svg',
    'home': '${svgIconsBasePath}home_icon.svg',
    'retry': '${svgIconsBasePath}retry_icon.svg',
    'nextLevel': '${svgIconsBasePath}next_level_icon.svg',
    'back': '${svgIconsBasePath}nav_back.svg', // Bu dosya yok, Material icon kullanacak
  };



  // Firebase Koleksiyonları
  static const String usersCollection = 'users';
  static const String leaderboardCollection = 'leaderboard';
  static const String gameSessionsCollection = 'game_sessions';

  // Local Storage Keys
  static const String userIdKey = 'user_id';
  static const String usernameKey = 'username';
  static const String currentLevelKey = 'current_level';

  static const String bonusViewUsedKey = 'bonus_view_used';
  static const String bestTimesKey = 'best_times';

  // Sınır Değerleri
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 20;
  static const int maxMemoryUsageMB = 100;
  static const double minFrameRate = 55.0;

  // Debug/Test Flags
  static const bool enableDebugMode = false;
  static const bool enablePerformanceOverlay = false;
  static const bool enableTestData = false;
} 