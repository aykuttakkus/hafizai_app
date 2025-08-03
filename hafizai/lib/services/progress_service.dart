import 'package:shared_preferences/shared_preferences.dart';
import 'user_service.dart';

/// Oyun ilerlemesini yöneten servis
class ProgressService {
  static final ProgressService _instance = ProgressService._internal();
  factory ProgressService() => _instance;
  ProgressService._internal();

  static ProgressService get instance => _instance;

  static const String _completedLevelsKey = 'completed_levels';
  static const String _currentLevelKey = 'current_level';

  /// Belirtilen seviyeyi tamamlandı olarak işaretler
  Future<void> markLevelAsCompleted(int level) async {
    try {
      final username = await UserService.instance.getUsername();
      if (username == null || username.isEmpty) {
        print('No username found, cannot save progress');
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final currentLevelKey = '${_currentLevelKey}_$username';
      
      final completedLevels = prefs.getStringList(completedLevelsKey) ?? [];
      
      if (!completedLevels.contains(level.toString())) {
        completedLevels.add(level.toString());
        await prefs.setStringList(completedLevelsKey, completedLevels);
      }
      
      // Mevcut seviyeyi güncelle
      await prefs.setInt(currentLevelKey, level + 1);
    } catch (e) {
      print('Error marking level as completed: $e');
    }
  }

  /// Açılmış seviyeleri döndürür
  Future<List<int>> getUnlockedLevels() async {
    try {
      final username = await UserService.instance.getUsername();
      if (username == null || username.isEmpty) {
        return [1]; // Kullanıcı adı yoksa sadece ilk seviye açık
      }

      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final completedLevels = prefs.getStringList(completedLevelsKey) ?? [];
      
      // Tamamlanan seviyeler + 1 (bir sonraki seviye açılır)
      final unlockedLevels = <int>[1]; // İlk seviye her zaman açık
      
      for (final levelStr in completedLevels) {
        final level = int.tryParse(levelStr);
        if (level != null && level < 10) { // Maksimum 10 seviye
          unlockedLevels.add(level + 1);
        }
      }
      
      return unlockedLevels.toSet().toList()..sort();
    } catch (e) {
      print('Error getting unlocked levels: $e');
      return [1]; // Hata durumunda sadece ilk seviye açık
    }
  }

  /// Tamamlanan seviyeleri döndürür
  Future<List<int>> getCompletedLevels() async {
    try {
      final username = await UserService.instance.getUsername();
      if (username == null || username.isEmpty) {
        return [];
      }

      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final completedLevels = prefs.getStringList(completedLevelsKey) ?? [];
      
      return completedLevels
          .map((levelStr) => int.tryParse(levelStr))
          .where((level) => level != null)
          .cast<int>()
          .toList();
    } catch (e) {
      print('Error getting completed levels: $e');
      return [];
    }
  }

  /// Belirtilen seviyenin tamamlanıp tamamlanmadığını kontrol eder
  Future<bool> isLevelCompleted(int level) async {
    try {
      final username = await UserService.instance.getUsername();
      if (username == null || username.isEmpty) {
        return false;
      }

      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final completedLevels = prefs.getStringList(completedLevelsKey) ?? [];
      return completedLevels.contains(level.toString());
    } catch (e) {
      print('Error checking level completion: $e');
      return false;
    }
  }

  /// Mevcut seviyeyi döndürür
  Future<int> getCurrentLevel() async {
    try {
      final username = await UserService.instance.getUsername();
      if (username == null || username.isEmpty) {
        return 1;
      }

      final prefs = await SharedPreferences.getInstance();
      final currentLevelKey = '${_currentLevelKey}_$username';
      return prefs.getInt(currentLevelKey) ?? 1;
    } catch (e) {
      print('Error getting current level: $e');
      return 1;
    }
  }

  /// İlerlemeyi sıfırlar (tüm seviyeleri kilitler)
  Future<void> resetProgress() async {
    try {
      final username = await UserService.instance.getUsername();
      if (username == null || username.isEmpty) {
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final currentLevelKey = '${_currentLevelKey}_$username';
      
      await prefs.remove(completedLevelsKey);
      await prefs.setInt(currentLevelKey, 1);
    } catch (e) {
      print('Error resetting progress: $e');
    }
  }

  /// Belirli bir kullanıcının ilerleme verilerini getirir
  Future<Map<String, dynamic>> getUserProgressData(String username) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final currentLevelKey = '${_currentLevelKey}_$username';
      
      final completedLevels = prefs.getStringList(completedLevelsKey) ?? [];
      final currentLevel = prefs.getInt(currentLevelKey) ?? 1;
      
      return {
        'username': username,
        'completedLevels': completedLevels.map((level) => int.tryParse(level)).where((level) => level != null).cast<int>().toList(),
        'currentLevel': currentLevel,
        'unlockedLevels': _calculateUnlockedLevels(completedLevels),
      };
    } catch (e) {
      print('Error getting user progress data: $e');
      return {
        'username': username,
        'completedLevels': [],
        'currentLevel': 1,
        'unlockedLevels': [1],
      };
    }
  }

  /// Tamamlanan seviyelerden açık seviyeleri hesaplar
  List<int> _calculateUnlockedLevels(List<String> completedLevels) {
    final unlockedLevels = <int>[1]; // İlk seviye her zaman açık
    
    for (final levelStr in completedLevels) {
      final level = int.tryParse(levelStr);
      if (level != null && level < 10) { // Maksimum 10 seviye
        unlockedLevels.add(level + 1);
      }
    }
    
    return unlockedLevels.toSet().toList()..sort();
  }

  /// Tüm kullanıcıların ilerleme verilerini getirir (debug/admin amaçlı)
  Future<List<Map<String, dynamic>>> getAllUsersProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      
      final userProgressList = <Map<String, dynamic>>[];
      final usernames = <String>{};
      
      // Tüm completed_levels key'lerini bul
      for (final key in keys) {
        if (key.startsWith(_completedLevelsKey)) {
          final username = key.substring(_completedLevelsKey.length + 1); // +1 for underscore
          usernames.add(username);
        }
      }
      
      // Her kullanıcı için ilerleme verilerini getir
      for (final username in usernames) {
        final progressData = await getUserProgressData(username);
        userProgressList.add(progressData);
      }
      
      return userProgressList;
    } catch (e) {
      print('Error getting all users progress: $e');
      return [];
    }
  }

  /// Belirli bir kullanıcı için tüm seviyeleri tamamlandı olarak işaretler (test amaçlı)
  Future<void> setupUserWithAllLevelsCompleted(String username) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final completedLevelsKey = '${_completedLevelsKey}_$username';
      final currentLevelKey = '${_currentLevelKey}_$username';
      
      // Tüm seviyeleri (1-10) tamamlandı olarak işaretle
      final allCompletedLevels = List.generate(10, (index) => (index + 1).toString());
      
      await prefs.setStringList(completedLevelsKey, allCompletedLevels);
      await prefs.setInt(currentLevelKey, 11); // Bir sonraki seviye (11. seviye yok, oyun tamamlandı)
      
      print('User $username now has all levels completed');
    } catch (e) {
      print('Error setting up user with all levels completed: $e');
    }
  }
} 