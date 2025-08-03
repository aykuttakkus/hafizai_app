import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Added for SvgPicture
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../themes/app_theme.dart';
import '../../widgets/common/app_icon_button.dart';
import '../../widgets/game/game_grid.dart';
import '../../widgets/game/timer_widget.dart';
import '../../widgets/game/target_pattern_widget.dart';

import '../../../services/progress_service.dart';
import '../../../services/music_service.dart';
import '../../../data/models/puzzle_data.dart';
import '../../../data/models/puzzle_target.dart';

/// Hafizai oyunu ana oyun ekranı
class GameScreen extends StatefulWidget {
  final int? level;
  
  const GameScreen({super.key, this.level});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late Animation<Offset> _headerSlideAnimation;
  late Animation<Offset> _gridSlideAnimation;
  late Animation<Offset> _controlsSlideAnimation;

  // Oyun durumu
  bool _isBonusViewUsed = false;
  bool _isTargetPatternVisible = false; // Hedef desen görünürlüğü
  final int _remainingTime = 999999; // TEST: Süreyi durdurduk
  late int _currentLevel;
  bool _disposed = false;
  bool _isPaused = false; // Timer pause durumu
  
  // Müzik servisi
  final MusicService _musicService = MusicService();

  
  // Puzzle sistemi
  PuzzleTarget? _currentPuzzle;
  bool _isPuzzleCompleted = false;
  
  // GameGrid için GlobalKey
  final GlobalKey<GameGridState> _gameGridKey = GlobalKey<GameGridState>();

  @override
  void initState() {
    super.initState();
    _currentLevel = widget.level ?? 1; // Default level 1
    _initializeAnimations();
    _startEntryAnimations();

    _loadPuzzle();
    // Müzik başlatma kaldırıldı - müzik ana menüden devam eder
    
    // Tüm seviyeler için hedef desen görünür (1-10)
    _isTargetPatternVisible = true;
    
    // Level 6-10 için 20 saniye sonra gizle, 1-5 için sürekli görünür
    if (_currentLevel >= 6) {
      _hideTargetPatternAfterDelay();
    }
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: AnimationConstants.screenTransitionDuration,
      vsync: this,
    );

    // Header animasyonu (yukarıdan aşağı)
    _headerSlideAnimation = Tween<Offset>(
      begin: AnimationConstants.slideDownBegin,
      end: AnimationConstants.slideDownEnd,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
    ));

    // Grid animasyonu (sol taraftan)
    _gridSlideAnimation = Tween<Offset>(
      begin: AnimationConstants.slideLeftBegin,
      end: AnimationConstants.slideLeftEnd,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.2, 0.6, curve: Curves.easeOut),
    ));

    // Controls animasyonu (aşağıdan yukarı)
    _controlsSlideAnimation = Tween<Offset>(
      begin: AnimationConstants.slideUpBegin,
      end: AnimationConstants.slideUpEnd,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.4, 0.8, curve: Curves.easeOut),
    ));
  }

  Future<void> _startEntryAnimations() async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (_disposed) return;
    
    if (!_disposed) _slideController.forward();
  }





  void _loadPuzzle() {
    _currentPuzzle = PuzzleData.getPuzzleForLevel(_currentLevel);
    if (_currentPuzzle != null) {
      print('Puzzle loaded for level $_currentLevel: ${_currentPuzzle!.description}');
    }
  }
  
  void _hideTargetPatternAfterDelay() {
    Future.delayed(const Duration(seconds: 20), () {
      if (mounted && !_disposed) {
        setState(() {
          _isTargetPatternVisible = false;
        });
      }
    });
  }
  
  void _showTargetPatternForBonusView() {
    setState(() {
      _isTargetPatternVisible = true;
    });
    
    // 10 saniye sonra gizle
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted && !_disposed) {
        setState(() {
          _isTargetPatternVisible = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header (Pause, Bonus View, Timer)
              _buildHeader(),
              
              const SizedBox(height: 8),
              
              // Game Grid - Expanded ile daha fazla alan
              Expanded(
                child: _buildGameArea(),
              ),
              
              // Controls kısmını kaldırıyoruz (flip button)
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SlideTransition(
      position: _headerSlideAnimation,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Pause Button - SVG kullanıyor
            GestureDetector(
              onTap: _onPauseTap,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.buttonBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  AppConstants.iconPaths['pause']!,
                  width: 64,
                  height: 64,
                ),
              ),
            ),
            
            // Bonus View Button (sadece 6-10. levellerde görünür)
            if (_currentLevel >= 6 && !_isBonusViewUsed)
              GestureDetector(
                onTap: _onBonusViewTap,
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: AppColors.buttonBackground,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SvgPicture.asset(
                    AppConstants.iconPaths['bonusView']!,
                    width: 64,
                    height: 64,
                  ),
                ),
              )
            else
              const SizedBox(width: 48), // Spacing placeholder
            
            // Timer
            TimerWidget(
              remainingTime: _remainingTime,
              totalTime: AppConstants.levelTimeLimits[_currentLevel] ?? 70,
              onTimeUp: _onTimeUp,
              isPaused: _isPaused,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameArea() {
    return SlideTransition(
      position: _gridSlideAnimation,
      child: Column(
        children: [
          // Level indicator
          Text(
            'Seviye $_currentLevel',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Reference pattern (görev deseni)
          if (_currentPuzzle != null && !_isPuzzleCompleted && _isTargetPatternVisible)
            TargetPatternWidget(
              target: _currentPuzzle!,
              size: 200,
            ),
          
          const SizedBox(height: 24),
          
          // Game Grid (5x5)
          Expanded(
            child: GameGrid(
              key: _gameGridKey,
              onDiceFlip: _onDiceFlip,
              onDiceRotate: _onDiceRotate,
              onPuzzleCompleted: _onPuzzleCompleted,
              puzzleTarget: _currentPuzzle,
            ),
          ),
        ],
      ),
    );
  }

  // _buildControls metodunu kaldırdık - flip button artık yok

  // Event Handlers
  void _onPauseTap() {
    _showPauseDialog();
  }

  void _onBonusViewTap() {
    if (_isBonusViewUsed) return;
    
    setState(() {
      _isBonusViewUsed = true;
    });
    
    // Hedef deseni 10 saniye göster
    _showTargetPatternForBonusView();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Bonus görüntüleme kullanıldı!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onDiceFlip(int row, int col) {
    // TODO: Implement dice flip logic
  }

  void _onDiceRotate(int row, int col) {
    // TODO: Implement dice rotation logic
  }

  void _onPuzzleCompleted() async {
    if (!_isPuzzleCompleted) {
      setState(() {
        _isPuzzleCompleted = true;
      });
      
      // Level'i tamamlandı olarak işaretle
      await ProgressService.instance.markLevelAsCompleted(_currentLevel);
      
      // Level 10 için özel tamamlama ekranı
      if (_currentLevel == 10) {
        _showGameCompletionScreen();
      } else {
        _showSuccessDialog();
      }
    }
  }

  void _onFlipButtonTap() {
    // TODO: Implement flip button logic (rotate last selected dice)
  }

  void _onTimeUp() {
    // TODO: Handle time up scenario
    _showGameOverDialog();
  }

  void _showPauseDialog() {
    // Timer'ı durdur
    setState(() {
      _isPaused = true;
    });
    print('Game paused, _isPaused = $_isPaused');
    
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 100, horizontal: 40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(40, 40, 40, 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Başlık
                    Text(
                      'Oyun Duraklatıldı',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Timer İkonu
                    const Icon(
                      Icons.timer,
                      size: 80,
                      color: Colors.black,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Butonlar
                    Column(
                      children: [
                        // Üst sıra: Resume ve Home butonları
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Devam Et Butonu
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                                setState(() {
                                  _isPaused = false;
                                });
                                print('Game resumed, _isPaused = $_isPaused');
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                child: SvgPicture.asset(
                                  AppConstants.iconPaths['resume']!,
                                  width: 80,
                                  height: 80,
                                  colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                                  placeholderBuilder: (context) => Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.red,
                                    child: const Center(
                                      child: Text('RESUME\nSVG\nYOK', style: TextStyle(color: Colors.white, fontSize: 10)),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            // Ana Menü Butonu
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                                Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                child: SvgPicture.asset(
                                  AppConstants.iconPaths['home']!,
                                  width: 80,
                                  height: 80,
                                  colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Alt sıra: Müzik butonu
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Müzik Icon
                            GestureDetector(
                              onTap: () {
                                _showMusicSettingsDialog();
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                child: ValueListenableBuilder<bool>(
                                  valueListenable: _musicService.isMusicEnabledNotifier,
                                  builder: (context, isEnabled, child) {
                                    return Opacity(
                                      opacity: isEnabled ? 1.0 : 0.3,
                                      child: _buildSafeSvgIcon('music', 80, 80, color: Colors.black),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }



  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Başarı İkonu
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(35),
                  border: Border.all(color: AppColors.success, width: 2),
                ),
                child: const Icon(
                  Icons.check,
                  size: 55,
                  color: AppColors.success,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Başlık
              Text(
                'Tebrikler!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 4),
              
              Text(
                'Level $_currentLevel Tamamlandı!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 12),
              
              // Butonlar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Tekrar Et Butonu (Play ikonu)
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      _restartLevel();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        AppConstants.iconPaths['play']!,
                        width: 50,
                        height: 50,
                        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                      ),
                    ),
                  ),
                  
                  // Sonraki Level Butonu (Yeni ikon)
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      _goToNextLevel();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        AppConstants.iconPaths['nextLevel']!,
                        width: 50,
                        height: 50,
                        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                      ),
                    ),
                  ),
                  
                  // Ana Menü Butonu
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        AppConstants.iconPaths['home']!,
                        width: 50,
                        height: 50,
                        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _goToNextLevel() {
    final nextLevel = _currentLevel + 1;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GameScreen(level: nextLevel),
      ),
    );
  }

  void _showGameCompletionScreen() {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.9),
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFFD700), // Altın sarısı
                Color(0xFFFFA500), // Turuncu
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.orange, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Konfeti efekti için container
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: const Icon(
                  Icons.celebration,
                  size: 80,
                  color: Colors.white,
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Başlık
              Text(
                '🎉 TEBRİKLER! 🎉',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 16),
              
              Text(
                'Oyunu Başarıyla Tamamladınız!',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 12),
              
              Text(
                'Hafıza ve dikkat becerilerinizi geliştirdiniz!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 24),
              
              // Alt mesaj
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                ),
                child: Column(
                  children: [
                    Text(
                      '🚀 Diğer Bölümlerimiz',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      'Çok Yakında!',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Ana Menü Butonu
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.orange, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppConstants.iconPaths['home']!,
                        width: 32,
                        height: 32,
                        colorFilter: const ColorFilter.mode(Colors.orange, BlendMode.srcIn),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Ana Menü',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Timer İkonu
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(35),
                  border: Border.all(color: Colors.black, width: 2),
                ),
                child: const Icon(
                  Icons.timer,
                  size: 55,
                  color: Colors.black,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Başlık
              Text(
                'Süre Doldu!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 12),
              
              // Butonlar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Tekrar Dene Butonu
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      _restartLevel();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        AppConstants.iconPaths['flip']!,
                        width: 60,
                        height: 60,
                        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                      ),
                    ),
                  ),
                  
                  // Ana Menü Butonu
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: SvgPicture.asset(
                        AppConstants.iconPaths['home']!,
                        width: 60,
                        height: 60,
                        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _restartLevel() {
    // Seviyeyi yeniden başlat
    setState(() {
      // Game state'i sıfırla
      _isBonusViewUsed = false;
      _isPaused = false;
      _isPuzzleCompleted = false;
      _isTargetPatternVisible = false;
    });
    
    // Tüm seviyeler için hedef desen görünür (1-10)
    _isTargetPatternVisible = true;
    
    // Level 6-10 için 20 saniye sonra gizle, 1-5 için sürekli görünür
    if (_currentLevel >= 6) {
      _hideTargetPatternAfterDelay();
    }
    
    // Grid'i random olarak yeniden başlat
    _gameGridKey.currentState?.resetGrid();
  }

  Widget _buildSafeSvgIcon(String? iconKey, double width, double height, {Color? color}) {
    if (iconKey == null || !AppConstants.iconPaths.containsKey(iconKey)) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[300],
        child: Icon(
          Icons.error,
          size: width * 0.5,
          color: Colors.grey[600],
        ),
      );
    }
    
    return SvgPicture.asset(
      AppConstants.iconPaths[iconKey]!,
      width: width,
      height: height,
      colorFilter: color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null,
      placeholderBuilder: (context) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: Icon(
          Icons.music_note,
          size: width * 0.5,
          color: Colors.grey[400],
        ),
      ),
    );
  }

  void _showMusicSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: Colors.black, width: 2),
            ),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Başlık
                  Text(
                    'Müzik Ayarları',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Müzik İkonu
                  ValueListenableBuilder<bool>(
                    valueListenable: _musicService.isMusicEnabledNotifier,
                    builder: (context, isEnabled, child) {
                      return Opacity(
                        opacity: isEnabled ? 1.0 : 0.3,
                        child: _buildSafeSvgIcon('music', 60, 60, color: Colors.black),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Müzik Açma/Kapama Switch
                  ValueListenableBuilder<bool>(
                    valueListenable: _musicService.isMusicEnabledNotifier,
                    builder: (context, isEnabled, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Müzik',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Switch(
                            value: isEnabled,
                            onChanged: (value) async {
                              await _musicService.toggleMusic();
                              setDialogState(() {});
                            },
                            activeColor: Colors.black,
                          ),
                        ],
                      );
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Ses Seviyesi Slider (sadece müzik açıksa görünür)
                  ValueListenableBuilder<bool>(
                    valueListenable: _musicService.isMusicEnabledNotifier,
                    builder: (context, isEnabled, child) {
                      if (!isEnabled) return const SizedBox.shrink();
                      
                      return ValueListenableBuilder<double>(
                        valueListenable: _musicService.musicVolumeNotifier,
                        builder: (context, volume, child) {
                          return Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Ses Seviyesi',
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    '${(volume * 100).round()}%',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                              
                              const SizedBox(height: 8),
                              
                              Slider(
                                value: volume,
                                onChanged: (value) async {
                                  await _musicService.setVolume(value);
                                  setDialogState(() {});
                                },
                                activeColor: Colors.black,
                                inactiveColor: Colors.grey[300],
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Kapat Butonu
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Kapat',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
} 