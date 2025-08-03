import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../../data/models/puzzle_target.dart';

import 'dice_widget.dart';
import 'dart:math';

/// Hafizai oyunu 5x5 oyun ızgarası
class GameGrid extends StatefulWidget {
  final Function(int row, int col) onDiceFlip;
  final Function(int row, int col) onDiceRotate;
  final VoidCallback? onPuzzleCompleted;
  final PuzzleTarget? puzzleTarget;

  const GameGrid({
    super.key,
    required this.onDiceFlip,
    required this.onDiceRotate,
    this.onPuzzleCompleted,
    this.puzzleTarget,
  });

  @override
  State<GameGrid> createState() => GameGridState();
}

class GameGridState extends State<GameGrid>
    with TickerProviderStateMixin {
  late AnimationController _gridController;
  late List<List<AnimationController>> _diceControllers;
  late List<List<Animation<double>>> _diceAnimations;

  // Zar durumları (placeholder data)
  List<List<int>> _diceFaces = [];
  List<List<int>> _diceRotations = [];
  int? _selectedRow;
  int? _selectedCol;
  
  // Puzzle hedefi
  PuzzleTarget? _puzzleTarget;

  @override
  void initState() {
    super.initState();
    _initializeGrid();
    _initializeAnimations();
    _startGridAnimation();
    
    // Puzzle target'ı ayarla
    if (widget.puzzleTarget != null) {
      _puzzleTarget = widget.puzzleTarget;
      print('Puzzle target set in initState: ${_puzzleTarget!.description}');
    }
  }
  
  @override
  void didUpdateWidget(GameGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Puzzle target değiştiğinde güncelle
    if (widget.puzzleTarget != oldWidget.puzzleTarget) {
      _puzzleTarget = widget.puzzleTarget;
      print('Puzzle target updated: ${_puzzleTarget?.description}');
    }
  }

  /// Grid'i random olarak yeniden başlatır
  void resetGrid() {
    setState(() {
      _initializeGrid();
      _selectedRow = null;
      _selectedCol = null;
    });
    
    // Animasyonları sıfırla ve yeniden başlat
    _gridController.reset();
    _startGridAnimation();
  }

  void _initializeGrid() {
    // 5x5 grid için random data
    final random = Random();
    
    _diceFaces = List.generate(
      AppConstants.gridSize,
      (row) => List.generate(
        AppConstants.gridSize, 
        (col) => random.nextInt(4) + 1, // 1-4 arası random zar yüzü
      ),
    );
    
    _diceRotations = List.generate(
      AppConstants.gridSize,
      (row) => List.generate(
        AppConstants.gridSize, 
        (col) => random.nextInt(4) * 90, // 0°, 90°, 180°, 270° rotasyon
      ),
    );
  }

  void _initializeAnimations() {
    _gridController = AnimationController(
      duration: AnimationConstants.gridRefreshAnimation,
      vsync: this,
    );

    // Her zar için ayrı animation controller
    _diceControllers = List.generate(
      AppConstants.gridSize,
      (row) => List.generate(
        AppConstants.gridSize,
        (col) => AnimationController(
          duration: AnimationConstants.diceFlipDuration,
          vsync: this,
        ),
      ),
    );

    // Her zar için stagger animasyonu
    _diceAnimations = List.generate(
      AppConstants.gridSize,
      (row) => List.generate(
        AppConstants.gridSize,
        (col) {
          final delay = (row * AppConstants.gridSize + col) * 0.05;
          return Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(CurvedAnimation(
            parent: _gridController,
            curve: Interval(
              delay,
              delay + 0.3,
              curve: AnimationConstants.fadeAnimationCurve,
            ),
          ));
        },
      ),
    );
  }

  Future<void> _startGridAnimation() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _gridController.forward();
  }

  @override
  void dispose() {
    _gridController.dispose();
    for (var row in _diceControllers) {
      for (var controller in row) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 350,
        height: 350,
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gridBorder, width: 2),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowMedium,
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: _buildGridContent(),
      ),
    );
  }

  Widget _buildGridContent() {
    return Column(
      children: List.generate(AppConstants.gridSize, (row) {
        return Expanded(
          child: Row(
            children: List.generate(AppConstants.gridSize, (col) {
              return Expanded(
                child: _buildDiceCell(row, col),
              );
            }),
          ),
        );
      }),
    );
  }

  Widget _buildDiceCell(int row, int col) {
    final isSelected = _selectedRow == row && _selectedCol == col;
    
    return Container(
      margin: const EdgeInsets.all(2.0),
      child: DiceWidget(
        face: _diceFaces[row][col],
        rotation: _diceRotations[row][col],
        isSelected: isSelected,
        onTap: () => _onDiceTap(row, col),
        onLongPress: () => _onDiceLongPress(row, col),
      ),
    );
  }

  void _onDiceTap(int row, int col) {
    setState(() {
      // Yüz değiştirme (1→2→3→4→1)
      _diceFaces[row][col] = (_diceFaces[row][col] % AppConstants.diceFaces) + 1;
    });
    
    // Flip animasyonu
    _diceControllers[row][col].forward().then((_) {
      _diceControllers[row][col].reverse();
    });
    
    widget.onDiceFlip(row, col);
    
    // Puzzle completion kontrolü
    _checkAndNotifyCompletion();
  }

  void _onDiceLongPress(int row, int col) {
    setState(() {
      // Sadece seçili zar işaretleme ve döndürme
      _selectedRow = row;
      _selectedCol = col;
      
      // 90° döndürme
      final currentRotation = _diceRotations[row][col];
      final nextRotationIndex = (AppConstants.diceRotations.indexOf(currentRotation) + 1) % 
          AppConstants.diceRotations.length;
      _diceRotations[row][col] = AppConstants.diceRotations[nextRotationIndex];
    });
    
    // Rotation animasyonu
    _diceControllers[row][col].forward().then((_) {
      _diceControllers[row][col].reverse();
    });
    
    widget.onDiceRotate(row, col);
    
    // Puzzle completion kontrolü
    _checkAndNotifyCompletion();
  }

  /// External methods for game logic
  void flipSelectedDice() {
    if (_selectedRow != null && _selectedCol != null) {
      _onDiceLongPress(_selectedRow!, _selectedCol!);
    }
  }

  void updateGrid(List<List<int>> newFaces, List<List<int>> newRotations) {
    setState(() {
      _diceFaces = newFaces;
      _diceRotations = newRotations;
    });
  }

  void resetSelection() {
    setState(() {
      _selectedRow = null;
      _selectedCol = null;
    });
  }

  void animateSuccess() {
    // Success animasyonu için tüm zarları sırayla titret
    for (int row = 0; row < AppConstants.gridSize; row++) {
      for (int col = 0; col < AppConstants.gridSize; col++) {
        Future.delayed(
          Duration(milliseconds: (row * AppConstants.gridSize + col) * 50),
          () {
            if (mounted) {
              _diceControllers[row][col].forward().then((_) {
                _diceControllers[row][col].reverse();
              });
            }
          },
        );
      }
    }
  }

  void animateFailure() {
    // Failure animasyonu için grid'i shake effect ile titret
    _gridController.reverse().then((_) {
      if (mounted) {
        _gridController.forward();
      }
    });
  }


  
  /// Puzzle'ın tamamlanıp tamamlanmadığını kontrol et
  bool _checkPuzzleCompletion() {
    if (_puzzleTarget == null) return false;
    
    for (int row = 0; row < AppConstants.gridSize; row++) {
      for (int col = 0; col < AppConstants.gridSize; col++) {
        final currentDice = DiceState(
          face: _diceFaces[row][col],
          rotation: _diceRotations[row][col],
        );
        final targetDice = _puzzleTarget!.targetPattern[row][col];
        
        if (currentDice != targetDice) {
          return false;
        }
      }
    }
    
    return true;
  }
  
  /// Puzzle completion kontrolü yap ve callback'i çağır
  void _checkAndNotifyCompletion() {
    if (_checkPuzzleCompletion()) {
      print('Puzzle completed!');
      widget.onPuzzleCompleted?.call();
    }
  }
} 