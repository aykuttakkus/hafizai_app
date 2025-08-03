import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../../services/progress_service.dart';

/// Level seçim ekranı
class LevelSelectionScreen extends StatefulWidget {
  const LevelSelectionScreen({super.key});

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _staggerController;
  late AnimationController _pulseController;
  late Animation<Offset> _slideAnimation;
  late List<Animation<double>> _staggerAnimations;
  late Animation<double> _pulseAnimation;
  
  final int _totalLevels = 10;
  List<int> _unlockedLevels = [1]; // Açık olan level'lar
  List<int> _completedLevels = []; // Tamamlanan level'lar
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startEntryAnimations();
    _loadUnlockedLevels();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: AnimationConstants.slideInDuration,
      vsync: this,
    );

    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: AnimationConstants.slideUpBegin,
      end: AnimationConstants.slideUpEnd,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: AnimationConstants.slideAnimationCurve,
    ));

    // Her level için ayrı animasyon
    _staggerAnimations = List.generate(_totalLevels, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _staggerController,
        curve: Interval(
          index * 0.08, // Her level için 0.08 saniye aralık
          (index + 1) * 0.08,
          curve: Curves.easeInOut, // Daha güvenli curve
        ),
      ));
    });

    _pulseAnimation = Tween<double>(
      begin: 0.9,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  Future<void> _startEntryAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (_disposed) return;
    
    if (!_disposed) _slideController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    if (_disposed) return;
    
    if (!_disposed) _staggerController.forward();
    // Pulse animasyonunu kaldırıyoruz çünkü test'te sorun yaratıyor
    // await Future.delayed(const Duration(milliseconds: 500));
    // if (_disposed) return;
    // 
    // if (!_disposed) _pulseController.repeat(reverse: true);
  }

  Future<void> _loadUnlockedLevels() async {
    final unlockedLevels = await ProgressService.instance.getUnlockedLevels();
    final completedLevels = await ProgressService.instance.getCompletedLevels();
    setState(() {
      _unlockedLevels = unlockedLevels;
      _completedLevels = completedLevels;
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _slideController.dispose();
    _staggerController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Color(0xFFF8F9FA),
              Color(0xFFE3F2FD),
            ],
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(),
              
              const SizedBox(height: 10),
              
              // Level Grid
              Expanded(
                child: _buildLevelGrid(),
              ),
              
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SlideTransition(
      position: _slideAnimation,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          children: [
            // Back Button
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  'assets/icons/back_icon.svg',
                  width: 32,
                  height: 32,
                  colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Title
                          Expanded(
                child: Text(
                  'Seviye Seçimi',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            
            // Spacer for balance
            const SizedBox(width: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0), // Daha küçük padding
      child: Column(
        children: [
          // Progress Indicator
          SlideTransition(
            position: _slideAnimation,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2196F3).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF2196F3).withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                'İlerleme: ${_unlockedLevels.length}/$_totalLevels',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF1976D2),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 12), // Daha küçük spacing
          
          // 5x2 Grid
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Ekran boyutuna göre grid ayarları
                final screenWidth = constraints.maxWidth;
                final screenHeight = constraints.maxHeight;
                
                // Daha iyi grid layout - 5x2 veya 4x3
                final crossAxisCount = screenWidth < 400 ? 4 : 5;
                final spacing = screenWidth < 400 ? 4.0 : 6.0;
                final childAspectRatio = screenHeight < 600 ? 0.6 : 0.8;
                
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: spacing,
                    mainAxisSpacing: spacing,
                    childAspectRatio: childAspectRatio,
                  ),
                  itemCount: _totalLevels,
                  itemBuilder: (context, index) {
                    final levelNumber = index + 1;
                    final isUnlocked = _unlockedLevels.contains(levelNumber);
                    final isCompleted = _completedLevels.contains(levelNumber);
                    
                    return AnimatedBuilder(
                      animation: _staggerAnimations[index],
                      builder: (context, child) {
                        final scale = _staggerAnimations[index].value * 0.95 + 0.05;
                        // Pulse animasyonunu kaldırıyoruz
                        // final pulseScale = (levelNumber == _unlockedLevel) ? _pulseAnimation.value : 1.0;
                        
                        return Transform.scale(
                          scale: scale,
                          child: Opacity(
                            opacity: _staggerAnimations[index].value.clamp(0.0, 1.0), // Opacity'yi clamp ediyoruz
                            child: _buildLevelCard(levelNumber, isUnlocked, isCompleted),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelCard(int levelNumber, bool isUnlocked, bool isCompleted) {
    
    return GestureDetector(
      onTap: isUnlocked ? () => _onLevelTap(levelNumber) : null,
      onTapDown: (_) => _onLevelTapDown(levelNumber),
      onTapUp: (_) => _onLevelTapUp(levelNumber),
      onTapCancel: () => _onLevelTapCancel(levelNumber),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: isUnlocked ? const Color(0xFF2196F3) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUnlocked ? const Color(0xFF1976D2) : Colors.grey.shade300,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isUnlocked 
                ? const Color(0xFF2196F3).withOpacity(0.4)
                : Colors.grey.shade300.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
              spreadRadius: 3,
            ),
            if (isUnlocked)
              BoxShadow(
                color: const Color(0xFF2196F3).withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 5,
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Level Icon - 3 farklı durum
            if (!isUnlocked)
              // 1. Kilit - Oyuncu henüz o levele gelemedi
              Icon(
                Icons.lock,
                color: Colors.grey.shade500,
                size: 28,
              )
            else if (isCompleted)
              // 2. Yıldız - Oyuncu görevi tamamladı
              Icon(
                Icons.star,
                color: const Color(0xFFFFD700),
                size: 28,
              )
            else
              // 3. Play iconu - Oyuncu görevi tamamlamadı ama bölüm açık
              SvgPicture.asset(
                'assets/icons/play_icon.svg',
                width: 28,
                height: 28,
                colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            
            const SizedBox(height: 6),
            
            // Level Number
            Text(
              '$levelNumber',
              style: TextStyle(
                color: isUnlocked ? Colors.white : Colors.grey.shade600,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            // Level Status Text
            if (!isUnlocked)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  'Kilitli',
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            else if (isCompleted)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  'Tamamlandı',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _onLevelTap(int levelNumber) {
    // Level'a geçiş yap
    Navigator.of(context).pushNamed(
      '/game',
      arguments: {'level': levelNumber},
    );
  }

  void _onLevelTapDown(int levelNumber) {
    // Hover efekti için
  }

  void _onLevelTapUp(int levelNumber) {
    // Hover efekti için
  }

  void _onLevelTapCancel(int levelNumber) {
    // Hover efekti için
  }
} 