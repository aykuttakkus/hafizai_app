/// Puzzle hedef modeli
class PuzzleTarget {
  final int level;
  final List<List<DiceState>> targetPattern;
  final String description;

  const PuzzleTarget({
    required this.level,
    required this.targetPattern,
    required this.description,
  });
}

/// Zar durumu modeli
class DiceState {
  final int face; // 1-4 arası zar yüzü
  final int rotation; // 0, 90, 180, 270 derece

  const DiceState({
    required this.face,
    required this.rotation,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DiceState) return false;
    
    // Yüz kontrolü (her zaman gerekli)
    if (other.face != face) return false;
    
    // Döndürme kontrolü (sadece Yüz 3 için gerekli)
    if (face == 3 && other.rotation != rotation) return false;
    
    // Yüz 1, 2, 4 için döndürme kontrolü yapılmıyor (simetrik oldukları için)
    return true;
  }

  @override
  int get hashCode {
    // Yüz 1, 2, 4 için sadece face hash'i kullan
    if (face != 3) return face.hashCode;
    // Yüz 3 için face ve rotation hash'i kullan
    return face.hashCode ^ rotation.hashCode;
  }

  @override
  String toString() => 'DiceState(face: $face, rotation: $rotation)';
} 