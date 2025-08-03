import 'package:flutter/material.dart';
import '../../../data/models/puzzle_target.dart';
import '../../../core/constants/app_colors.dart';
import 'dice_widget.dart';

/// Görev deseni görselleştirme widget'ı
class TargetPatternWidget extends StatelessWidget {
  final PuzzleTarget target;
  final double size;

  const TargetPatternWidget({
    super.key,
    required this.target,
    this.size = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gridBorder, width: 2),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowMedium,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: _buildPatternGrid(),
      ),
    );
  }

  Widget _buildPatternGrid() {
    // Grid zarlarının boyutunu hesapla
    // Grid: 350x350 container, 12px padding = 326x326 grid alanı
    // 5x5 grid = her zar ~65x65 piksel
    final gridSize = size - 16; // 8px padding her iki taraftan
    final diceSize = gridSize / 5;
    
    return Column(
      children: List.generate(5, (row) {
        return Expanded(
          child: Row(
            children: List.generate(5, (col) {
              final diceState = target.targetPattern[row][col];
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.all(1.0),
                  child: SizedBox(
                    width: diceSize,
                    height: diceSize,
                    child: DiceWidget(
                      face: diceState.face,
                      rotation: diceState.rotation,
                      isSelected: false,
                      onTap: () {}, // Görev deseninde tıklama yok
                      onLongPress: () {}, // Görev deseninde tıklama yok
                      showAnimation: false, // Animasyon yok
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      }),
    );
  }
} 