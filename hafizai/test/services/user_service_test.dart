import 'package:flutter_test/flutter_test.dart';
import 'package:hafizai/services/user_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('UserService Tests', () {
    late UserService userService;

    setUp(() {
      userService = UserService.instance;
    });

    group('Username Validation', () {
      test('should validate valid usernames', () {
        expect(userService.isValidUsername('test'), true);
        expect(userService.isValidUsername('test123'), true);
        expect(userService.isValidUsername('test_user'), true);
        expect(userService.isValidUsername('TestUser'), true);
      });

      test('should reject invalid usernames', () {
        expect(userService.isValidUsername(''), false);
        expect(userService.isValidUsername('ab'), false); // too short
        expect(userService.isValidUsername('a' * 21), false); // too long
        expect(userService.isValidUsername('test@user'), false); // invalid chars
        expect(userService.isValidUsername('test user'), false); // space
        expect(userService.isValidUsername('test-user'), false); // hyphen
      });
    });

    group('Username Storage', () {
      test('should validate username format', () {
        const testUsername = 'testuser';
        expect(userService.isValidUsername(testUsername), true);
      });

      test('should reject invalid username format', () {
        expect(userService.isValidUsername(''), false);
        expect(userService.isValidUsername('ab'), false);
        expect(userService.isValidUsername('a' * 21), false);
        expect(userService.isValidUsername('test@user'), false);
      });
    });

    group('Leaderboard Operations', () {
      test('should create leaderboard entry', () {
        final entry = LeaderboardEntry(
          rank: 1,
          username: 'testuser',
          totalTime: 300, // 5 minutes
          completedLevels: 10,
          completedAt: DateTime.now(),
        );
        
        expect(entry.username, 'testuser');
        expect(entry.totalTime, 300);
        expect(entry.completedLevels, 10);
      });
    });

    group('LeaderboardEntry', () {
      test('should format time correctly', () {
        final entry = LeaderboardEntry(
          rank: 1,
          username: 'testuser',
          totalTime: 125, // 2 minutes 5 seconds
          completedLevels: 10,
          completedAt: DateTime.now(),
        );
        
        expect(entry.formattedTime, '02:05');
      });

      test('should serialize and deserialize correctly', () {
        final originalEntry = LeaderboardEntry(
          rank: 1,
          username: 'testuser',
          totalTime: 300,
          completedLevels: 10,
          completedAt: DateTime(2024, 1, 1, 12, 0, 0),
        );
        
        final json = originalEntry.toJson();
        final deserializedEntry = LeaderboardEntry.fromJson(json);
        
        expect(deserializedEntry.rank, originalEntry.rank);
        expect(deserializedEntry.username, originalEntry.username);
        expect(deserializedEntry.totalTime, originalEntry.totalTime);
        expect(deserializedEntry.completedLevels, originalEntry.completedLevels);
        expect(deserializedEntry.completedAt, originalEntry.completedAt);
      });

      test('should copy with new values', () {
        final originalEntry = LeaderboardEntry(
          rank: 1,
          username: 'testuser',
          totalTime: 300,
          completedLevels: 10,
          completedAt: DateTime.now(),
        );
        
        final copiedEntry = originalEntry.copyWith(
          rank: 2,
          totalTime: 250,
        );
        
        expect(copiedEntry.rank, 2);
        expect(copiedEntry.username, originalEntry.username);
        expect(copiedEntry.totalTime, 250);
        expect(copiedEntry.completedLevels, originalEntry.completedLevels);
        expect(copiedEntry.completedAt, originalEntry.completedAt);
      });
    });
  });
} 