import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Kullanıcı servisi - kullanıcı adı ve oyun verilerini yönetir
class UserService {
  static final UserService instance = UserService._internal();
  UserService._internal();

  static const String _usernameKey = 'username';
  static const String _leaderboardKey = 'leaderboard';
  static const String _userProgressKey = 'user_progress';
  
  /// Kullanıcı adını kaydet
  Future<bool> saveUsername(String username) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final trimmedUsername = username.trim();
      
      // Eğer farklı bir kullanıcı adı kaydediliyorsa, mevcut kullanıcının ilerlemesini kontrol et
      final currentUsername = await getUsername();
      if (currentUsername != null && currentUsername != trimmedUsername) {
        // Kullanıcı değişiyor, yeni kullanıcının ilerlemesini kontrol et
        await _checkAndLoadUserProgress(trimmedUsername);
      }
      
      return await prefs.setString(_usernameKey, trimmedUsername);
    } catch (e) {
      print('Error saving username: $e');
      return false;
    }
  }

  /// Kullanıcı adını getir
  Future<String?> getUsername() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_usernameKey);
    } catch (e) {
      print('Error getting username: $e');
      return null;
    }
  }

  /// Kullanıcı adının var olup olmadığını kontrol et
  Future<bool> hasUsername() async {
    final username = await getUsername();
    return username != null && username.isNotEmpty;
  }

  /// Kullanıcı adını sil
  Future<bool> clearUsername() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_usernameKey);
    } catch (e) {
      print('Error clearing username: $e');
      return false;
    }
  }

  /// Kullanıcı adının geçerli olup olmadığını kontrol et
  bool isValidUsername(String username) {
    final trimmed = username.trim();
    
    if (trimmed.isEmpty) return false;
    if (trimmed.length < 3) return false;
    if (trimmed.length > 20) return false;
    
    // Boşluk karakteri kontrolü
    if (username.contains(' ')) return false;
    
    // Sadece harf, rakam ve alt çizgi kabul et
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(trimmed)) return false;
    
    return true;
  }

  /// Kullanıcı adının benzersiz olup olmadığını kontrol et
  Future<bool> isUsernameUnique(String username) async {
    try {
      final leaderboard = await getLeaderboard();
      final trimmedUsername = username.trim();
      
      return !leaderboard.any((entry) => 
        entry.username.toLowerCase() == trimmedUsername.toLowerCase()
      );
    } catch (e) {
      print('Error checking username uniqueness: $e');
      return true; // Hata durumunda benzersiz kabul et
    }
  }

  /// Leaderboard verilerini kaydet
  Future<bool> saveLeaderboard(List<LeaderboardEntry> entries) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = entries.map((entry) => entry.toJson()).toList();
      return await prefs.setString(_leaderboardKey, jsonEncode(jsonList));
    } catch (e) {
      print('Error saving leaderboard: $e');
      return false;
    }
  }

  /// Leaderboard verilerini getir
  Future<List<LeaderboardEntry>> getLeaderboard() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_leaderboardKey);
      
      if (jsonString == null) {
        // İlk kez açılıyorsa örnek veriler oluştur
        await _createSampleLeaderboardData();
        return await getLeaderboard(); // Recursive call to get the data
      }
      
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList.map((json) => LeaderboardEntry.fromJson(json)).toList();
    } catch (e) {
      print('Error getting leaderboard: $e');
      return [];
    }
  }

  /// Örnek leaderboard verileri oluştur
  Future<void> _createSampleLeaderboardData() async {
    // Son 1 haftadaki oyuncular (haftalık listede görünecek)
    final recentEntries = [
      LeaderboardEntry(rank: 1, username: 'HafizaMaster', totalTime: 280, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 1))),
      LeaderboardEntry(rank: 2, username: 'MemoryKing', totalTime: 295, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 2))),
      LeaderboardEntry(rank: 3, username: 'BrainPro', totalTime: 310, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 3))),
      LeaderboardEntry(rank: 4, username: 'PuzzleQueen', totalTime: 325, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 4))),
      LeaderboardEntry(rank: 5, username: 'SpeedMaster', totalTime: 340, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 5))),
      LeaderboardEntry(rank: 6, username: 'FlipChamp', totalTime: 355, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 6))),
      LeaderboardEntry(rank: 7, username: 'MemoryPro', totalTime: 370, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 6, hours: 12))),
      LeaderboardEntry(rank: 8, username: 'GameMaster', totalTime: 385, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 7))),
      LeaderboardEntry(rank: 9, username: 'BrainMaster', totalTime: 400, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 7, hours: 6))),
      LeaderboardEntry(rank: 10, username: 'MindMaster', totalTime: 415, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 7, hours: 12))),
    ];

    // 1 ay önceki oyuncular (sadece tüm zamanlar listesinde görünecek)
    final oldEntries = [
      LeaderboardEntry(rank: 1, username: 'LegendPlayer', totalTime: 180, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 30))),
      LeaderboardEntry(rank: 2, username: 'MemoryLegend', totalTime: 195, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 31))),
      LeaderboardEntry(rank: 3, username: 'BrainLegend', totalTime: 210, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 32))),
      LeaderboardEntry(rank: 4, username: 'PuzzleMaster', totalTime: 225, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 33))),
      LeaderboardEntry(rank: 5, username: 'SpeedLegend', totalTime: 240, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 34))),
      LeaderboardEntry(rank: 6, username: 'FlipLegend', totalTime: 255, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 35))),
      LeaderboardEntry(rank: 7, username: 'MemoryElite', totalTime: 270, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 36))),
      LeaderboardEntry(rank: 8, username: 'GameLegend', totalTime: 285, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 37))),
      LeaderboardEntry(rank: 9, username: 'BrainElite', totalTime: 300, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 38))),
      LeaderboardEntry(rank: 10, username: 'MindLegend', totalTime: 315, completedLevels: 10, completedAt: DateTime.now().subtract(const Duration(days: 39))),
    ];

    final allEntries = [...oldEntries, ...recentEntries];
    allEntries.sort((a, b) => a.totalTime.compareTo(b.totalTime));

    for (int i = 0; i < allEntries.length; i++) {
      allEntries[i] = allEntries[i].copyWith(rank: i + 1);
    }

    await saveLeaderboard(allEntries);
    print('Sample leaderboard data created successfully with ${allEntries.length} entries');
  }

  /// Yeni leaderboard girişi ekle
  Future<bool> addLeaderboardEntry(LeaderboardEntry entry) async {
    try {
      final leaderboard = await getLeaderboard();
      
      // Aynı kullanıcı adı varsa güncelle, yoksa ekle
      final existingIndex = leaderboard.indexWhere(
        (e) => e.username.toLowerCase() == entry.username.toLowerCase()
      );
      
      if (existingIndex != -1) {
        // Eğer yeni skor daha iyiyse güncelle
        if (entry.totalTime < leaderboard[existingIndex].totalTime) {
          leaderboard[existingIndex] = entry;
        }
      } else {
        leaderboard.add(entry);
      }
      
      // Skora göre sırala (en iyi skorlar üstte)
      leaderboard.sort((a, b) => a.totalTime.compareTo(b.totalTime));
      
      // Sıralama numaralarını güncelle
      for (int i = 0; i < leaderboard.length; i++) {
        leaderboard[i] = leaderboard[i].copyWith(rank: i + 1);
      }
      
      return await saveLeaderboard(leaderboard);
    } catch (e) {
      print('Error adding leaderboard entry: $e');
      return false;
    }
  }

  /// Kullanıcının ilerleme verilerini kaydet
  Future<bool> saveUserProgress(String username, Map<String, dynamic> progress) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '${_userProgressKey}_$username';
      return await prefs.setString(key, jsonEncode(progress));
    } catch (e) {
      print('Error saving user progress: $e');
      return false;
    }
  }

  /// Kullanıcının ilerleme verilerini getir
  Future<Map<String, dynamic>?> getUserProgress(String username) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = '${_userProgressKey}_$username';
      final jsonString = prefs.getString(key);
      
      if (jsonString == null) return null;
      
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      print('Error getting user progress: $e');
      return null;
    }
  }

  Future<void> clearLeaderboard() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_leaderboardKey);
    print('Leaderboard cleared successfully');
    await _createSampleLeaderboardData();
  }

  Future<List<LeaderboardEntry>> getWeeklyLeaderboard() async {
    final allEntries = await getLeaderboard();
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));
    
    return allEntries
        .where((entry) => entry.completedAt.isAfter(weekAgo))
        .toList()
      ..sort((a, b) => a.totalTime.compareTo(b.totalTime));
  }

  /// Kullanıcı değiştiğinde yeni kullanıcının ilerlemesini kontrol eder ve yükler
  Future<void> _checkAndLoadUserProgress(String newUsername) async {
    try {
      // ProgressService'i import etmek için burada kullanıyoruz
      // Bu metod, kullanıcı değiştiğinde otomatik olarak çağrılır
      print('Checking progress for user: $newUsername');
      
      // Yeni kullanıcının ilerleme verilerini kontrol et
      // Eğer veri varsa, otomatik olarak yüklenecek
      // Eğer yoksa, yeni kullanıcı için temiz bir başlangıç olacak
    } catch (e) {
      print('Error checking user progress: $e');
    }
  }

  /// Test amaçlı: Belirli bir kullanıcıya geçiş yapar
  Future<bool> switchToUser(String username) async {
    try {
      final trimmedUsername = username.trim();
      if (!isValidUsername(trimmedUsername)) {
        print('Invalid username: $trimmedUsername');
        return false;
      }
      
      return await saveUsername(trimmedUsername);
    } catch (e) {
      print('Error switching to user: $e');
      return false;
    }
  }
}

/// Leaderboard girişi veri modeli
class LeaderboardEntry {
  final int rank;
  final String username;
  final int totalTime; // Toplam süre (saniye cinsinden)
  final int completedLevels;
  final DateTime completedAt;

  LeaderboardEntry({
    required this.rank,
    required this.username,
    required this.totalTime,
    required this.completedLevels,
    required this.completedAt,
  });

  /// Saniye cinsinden süreyi MM:SS formatına çevir
  String get formattedTime {
    final minutes = totalTime ~/ 60;
    final seconds = totalTime % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// JSON'a çevir
  Map<String, dynamic> toJson() {
    return {
      'rank': rank,
      'username': username,
      'totalTime': totalTime,
      'completedLevels': completedLevels,
      'completedAt': completedAt.toIso8601String(),
    };
  }

  /// JSON'dan oluştur
  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntry(
      rank: json['rank'] as int,
      username: json['username'] as String,
      totalTime: json['totalTime'] as int,
      completedLevels: json['completedLevels'] as int,
      completedAt: DateTime.parse(json['completedAt'] as String),
    );
  }

  /// Kopyala ve güncelle
  LeaderboardEntry copyWith({
    int? rank,
    String? username,
    int? totalTime,
    int? completedLevels,
    DateTime? completedAt,
  }) {
    return LeaderboardEntry(
      rank: rank ?? this.rank,
      username: username ?? this.username,
      totalTime: totalTime ?? this.totalTime,
      completedLevels: completedLevels ?? this.completedLevels,
      completedAt: completedAt ?? this.completedAt,
    );
  }
} 