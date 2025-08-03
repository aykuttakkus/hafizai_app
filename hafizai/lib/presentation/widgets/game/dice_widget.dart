import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../themes/app_theme.dart';

/// Hafizai oyunu zar widget'ı
class DiceWidget extends StatefulWidget {
  final int face; // 1-4 arası zar yüzü
  final int rotation; // 0, 90, 180, 270 derece
  final bool isSelected; // Son seçili zar mı?
  final VoidCallback onTap; // Normal tıklama (yüz değiştir)
  final VoidCallback onLongPress; // Uzun basma (döndür)
  final bool showAnimation; // Animasyon gösterilsin mi?

  const DiceWidget({
    super.key,
    required this.face,
    required this.rotation,
    required this.onTap,
    required this.onLongPress,
    this.isSelected = false,
    this.showAnimation = true,
  });

  @override
  State<DiceWidget> createState() => _DiceWidgetState();
}

class _DiceWidgetState extends State<DiceWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnimation;



  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _pressController = AnimationController(
      duration: AnimationConstants.diceTapFeedback,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: AnimationConstants.scaleNormal,
      end: AnimationConstants.scaleMax,
    ).animate(CurvedAnimation(
      parent: _pressController,
      curve: AnimationConstants.bounceAnimationCurve,
    ));
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.showAnimation) {
      _pressController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    if (widget.showAnimation) {
      _pressController.reverse();
    }
  }

  void _handleTapCancel() {
    if (widget.showAnimation) {
      _pressController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Transform.rotate(
              angle: _degreesToRadians(widget.rotation.toDouble()),
              child: Container(
                decoration: widget.isSelected 
                    ? AppTheme.selectedDiceDecoration 
                    : AppTheme.diceDecoration,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: AspectRatio(
                    aspectRatio: 1.0,
                    child: _buildDiceFace(),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDiceFace() {
    // Placeholder olarak basit geometrik şekiller kullanıyoruz
    // Gerçek projede PNG asset'ler kullanılacak
    
    switch (widget.face) {
      case 1:
        return _buildSolidBlackFace();
      case 2:
        return _buildCenterDotFace();
      case 3:
        return _buildDiagonalHalfFace();
      case 4:
        return _buildDiagonalSplitFace();
      default:
        return _buildSolidBlackFace();
    }
  }

  /// Yüz 1: Tamamen siyah
  Widget _buildSolidBlackFace() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.diceBlack,
    );
  }

  /// Yüz 2: Beyaz arka plan, ortada siyah nokta
  Widget _buildCenterDotFace() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.diceWhite,
      child: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Zar boyutunun %15'i kadar nokta boyutu
            final dotSize = (constraints.maxWidth * 0.15).clamp(8.0, 32.0);
            return Container(
              width: dotSize,
              height: dotSize,
              decoration: const BoxDecoration(
                color: AppColors.diceBlack,
                shape: BoxShape.circle,
              ),
            );
          },
        ),
      ),
    );
  }

  /// Yüz 3: Çapraz yarım siyah
  Widget _buildDiagonalHalfFace() {
    return CustomPaint(
      size: const Size.square(double.infinity),
      painter: DiagonalHalfPainter(),
    );
  }

  /// Yüz 4: Tam beyaz
  Widget _buildDiagonalSplitFace() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.diceWhite,
    );
  }

  double _degreesToRadians(double degrees) {
    return degrees * (3.14159265359 / 180.0);
  }
}

/// Çapraz yarım için custom painter
class DiagonalHalfPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.diceBlack
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0); // Sol üst köşe
    path.lineTo(size.width, size.height); // Sağ alt köşe
    path.lineTo(0, size.height); // Sol alt köşe
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Çapraz tam bölünmüş için custom painter
class DiagonalSplitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.diceBlack
      ..style = PaintingStyle.fill;

    // Sol üst üçgen
    final path1 = Path();
    path1.moveTo(0, 0);
    path1.lineTo(size.width, 0);
    path1.lineTo(0, size.height);
    path1.close();

    // Sağ alt üçgen
    final path2 = Path();
    path2.moveTo(size.width, 0);
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Placeholder zar widget'ı (asset olmadığında)
class PlaceholderDiceWidget extends StatelessWidget {
  final int face;
  final int rotation;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const PlaceholderDiceWidget({
    super.key,
    required this.face,
    required this.rotation,
    required this.onTap,
    required this.onLongPress,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: isSelected 
            ? AppTheme.selectedDiceDecoration 
            : AppTheme.diceDecoration,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                face.toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.diceBlack,
                ),
              ),
              Text(
                '$rotation°',
                style: const TextStyle(
                  fontSize: 10,
                  color: AppColors.diceGray,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Asset tabanlı zar widget'ı (gelecekte kullanılacak)
class AssetDiceWidget extends StatelessWidget {
  final int face;
  final int rotation;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final String assetPath;

  const AssetDiceWidget({
    super.key,
    required this.face,
    required this.rotation,
    required this.onTap,
    required this.onLongPress,
    required this.assetPath,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Transform.rotate(
        angle: _degreesToRadians(rotation.toDouble()),
        child: Container(
          decoration: isSelected 
              ? AppTheme.selectedDiceDecoration 
              : AppTheme.diceDecoration,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.asset(
              assetPath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return PlaceholderDiceWidget(
                  face: face,
                  rotation: rotation,
                  isSelected: isSelected,
                  onTap: onTap,
                  onLongPress: onLongPress,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  double _degreesToRadians(double degrees) {
    return degrees * (3.14159265359 / 180.0);
  }
} 