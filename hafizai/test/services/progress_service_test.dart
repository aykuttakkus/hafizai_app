import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hafizai/services/progress_service.dart';
import 'package:hafizai/services/user_service.dart';

void main() {
  group('ProgressService Tests', () {
    late ProgressService progressService;
    late UserService userService;

    setUp(() {
      progressService = ProgressService.instance;
      userService = UserService.instance;
    });

    tearDown(() async {
      // Test sonrası temizlik
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();
      for (final key in keys) {
        if (key.startsWith('completed_levels_') || key.startsWith('current_level_')) {
          await prefs.remove(key);
        }
      }
    });

    test('should save and retrieve progress for specific username', () async {
      // Test kullanıcısı oluştur
      await userService.saveUsername('testuser');
      
      // Seviye 1'i tamamla
      await progressService.markLevelAsCompleted(1);
      
      // Tamamlanan seviyeleri kontrol et
      final completedLevels = await progressService.getCompletedLevels();
      expect(completedLevels, contains(1));
      
      // Açık seviyeleri kontrol et
      final unlockedLevels = await progressService.getUnlockedLevels();
      expect(unlockedLevels, contains(1));
      expect(unlockedLevels, contains(2)); // Seviye 1 tamamlandığında seviye 2 açılır
      
      // Mevcut seviyeyi kontrol et
      final currentLevel = await progressService.getCurrentLevel();
      expect(currentLevel, equals(2));
    });

    test('should handle multiple users with different progress', () async {
      // İlk kullanıcı
      await userService.saveUsername('user1');
      await progressService.markLevelAsCompleted(1);
      await progressService.markLevelAsCompleted(2);
      
      // İkinci kullanıcı
      await userService.saveUsername('user2');
      await progressService.markLevelAsCompleted(1);
      
      // İlk kullanıcının ilerlemesini kontrol et
      await userService.saveUsername('user1');
      final user1Completed = await progressService.getCompletedLevels();
      expect(user1Completed, containsAll([1, 2]));
      
      // İkinci kullanıcının ilerlemesini kontrol et
      await userService.saveUsername('user2');
      final user2Completed = await progressService.getCompletedLevels();
      expect(user2Completed, contains(1));
      expect(user2Completed, isNot(contains(2)));
    });

    test('should validate username without spaces', () {
      expect(userService.isValidUsername('aykutakkus'), isTrue);
      expect(userService.isValidUsername('aykut akkus'), isFalse);
      expect(userService.isValidUsername('aykut_akkus'), isTrue);
      expect(userService.isValidUsername('aykut-akkus'), isFalse);
    });

    test('should setup user with all levels completed', () async {
      await progressService.setupUserWithAllLevelsCompleted('aykutakkus');
      
      // aykutakkus kullanıcısının ilerlemesini kontrol et
      final progressData = await progressService.getUserProgressData('aykutakkus');
      
      expect(progressData['username'], equals('aykutakkus'));
      expect(progressData['completedLevels'], hasLength(10));
      expect(progressData['currentLevel'], equals(11));
      expect(progressData['unlockedLevels'], hasLength(10));
      
      // Tüm seviyelerin tamamlandığını kontrol et
      for (int i = 1; i <= 10; i++) {
        expect(progressData['completedLevels'], contains(i));
      }
    });
  });
} 