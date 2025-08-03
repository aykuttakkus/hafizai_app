import 'puzzle_target.dart';

/// Puzzle veri yönetimi
class PuzzleData {
  static const Map<int, PuzzleTarget> levelPuzzles = {
    1: PuzzleTarget(
      level: 1,
      description: "Köşeler ve merkez deseni",
      targetPattern: [
        [
          DiceState(face: 3, rotation: 180), // Sol üst köşe
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 180), // Sağ üst köşe
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 2, rotation: 0),   // Merkez - 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 3, rotation: 180), // Sol alt köşe
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 180), // Sağ alt köşe
        ],
      ],
    ),
    2: PuzzleTarget(
      level: 2,
      description: "Köşe ve merkez 3. yüz deseni",
      targetPattern: [
        [
          DiceState(face: 4, rotation: 0),   // Sol üst köşe
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 4, rotation: 0),   // Sağ üst köşe
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 4, rotation: 0),   // Sol alt köşe
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 4, rotation: 0),   // Sağ alt köşe
        ],
      ],
    ),
    3: PuzzleTarget(
      level: 3,
      description: "Karmaşık merkez ve köşe deseni",
      targetPattern: [
        [
          DiceState(face: 4, rotation: 0),   // Sol üst köşe
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 4, rotation: 0),   // Sağ üst köşe
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
        ],
        [
          DiceState(face: 4, rotation: 0),   // Sol alt köşe
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 1, rotation: 0),   // 0°
          DiceState(face: 4, rotation: 0),   // Sağ alt köşe
        ],
      ],
    ),
    4: PuzzleTarget(
      level: 4,
      description: "3. yüz rotasyon karmaşası",
      targetPattern: [
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
        [
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
        ],
      ],
    ),
    5: PuzzleTarget(
      level: 5,
      description: "Karmaşık 3. yüz ve 2. yüz deseni",
      targetPattern: [
        [
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
        ],
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
        ],
        [
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
        [
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
        ],
        [
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
      ],
    ),
    6: PuzzleTarget(
      level: 6,
      description: "Karmaşık 3. yüz ve 2. yüz deseni",
      targetPattern: [
        [
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
        ],
        [
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 2, rotation: 0),   // 2. yüz
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 2, rotation: 0),   // 2. yüz
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 2, rotation: 0),   // 2. yüz
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 2, rotation: 0),   // 2. yüz
        ],
      ],
    ),
    7: PuzzleTarget(
      level: 7,
      description: "Yoğun 3. yüz ve 4. yüz deseni",
      targetPattern: [
        [
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 4, rotation: 0),   // 4. yüz
        ],
        [
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
        [
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
        ],
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
        [
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
      ],
    ),
    8: PuzzleTarget(
      level: 8,
      description: "Karmaşık 3. yüz ve 4. yüz deseni",
      targetPattern: [
        [
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
        ],
        [
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
        [
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
        [
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
        ],
      ],
    ),
    9: PuzzleTarget(
      level: 9,
      description: "Yoğun 3. yüz rotasyon deseni",
      targetPattern: [
        [
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
        ],
        [
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
      ],
    ),
    10: PuzzleTarget(
      level: 10,
      description: "En karmaşık 3. yüz ve 4. yüz deseni",
      targetPattern: [
        [
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 2, rotation: 0),   // 2. yüz
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
        ],
        [
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
        ],
        [
          DiceState(face: 3, rotation: 90),  // 3. yüz 90°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 180), // 3. yüz 180°
          DiceState(face: 1, rotation: 0),   // 1. yüz
          DiceState(face: 1, rotation: 0),   // 1. yüz
        ],
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 4, rotation: 0),   // 4. yüz
        ],
        [
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 3, rotation: 0),   // 3. yüz 0°
          DiceState(face: 4, rotation: 0),   // 4. yüz
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
          DiceState(face: 3, rotation: 270), // 3. yüz 270°
        ],
      ],
    ),
  };

  /// Belirli bir level için puzzle hedefini getir
  static PuzzleTarget? getPuzzleForLevel(int level) {
    return levelPuzzles[level];
  }

  /// Level'in puzzle'ı var mı kontrol et
  static bool hasPuzzleForLevel(int level) {
    return levelPuzzles.containsKey(level);
  }
} 