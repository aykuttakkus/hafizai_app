import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../presentation/screens/auth/username_screen.dart';
import '../../../presentation/screens/home/home_screen.dart';
import '../../../services/user_service.dart';

/// Oyun Giriş Ekranı Widget'ı
class GameIntroScreen extends StatefulWidget {
  const GameIntroScreen({super.key});

  @override
  State<GameIntroScreen> createState() => _GameIntroScreenState();
}

class _GameIntroScreenState extends State<GameIntroScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _slideController;
  late AnimationController _exitController;
  late AnimationController _textController;
  late AnimationController _dotController;
  
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _exitAnimation;
  late Animation<double> _textAnimation;
  late Animation<double> _dotAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
    _navigateToNextScreen();
  }

  void _initializeAnimations() {
    // Fade in animasyonu - çok yumuşak ve belirgin
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    // Scale animasyonu - daha yumuşak
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 2200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.98,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOutCubic,
    ));

    // Slide animasyonu - daha yumuşak
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.02), // Çok az mesafe
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic, // Daha yumuşak curve
    ));

    // Çıkış animasyonu - daha yumuşak
    _exitController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _exitAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _exitController,
      curve: Curves.easeInOut,
    ));

    // Text animasyonu
    _textController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );
    _textAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeInOut,
    ));

    // Dot animasyonu
    _dotController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _dotAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _dotController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimations() async {
    // Animasyonları çok yumuşak sırayla başlat
    await Future.delayed(const Duration(milliseconds: 400));
    _fadeController.forward();
    
    await Future.delayed(const Duration(milliseconds: 500));
    _scaleController.forward();
    
    await Future.delayed(const Duration(milliseconds: 400));
    _slideController.forward();
    
    // Text animasyonlarını başlat
    await Future.delayed(const Duration(milliseconds: 600));
    _textController.forward();
    
    await Future.delayed(const Duration(milliseconds: 400));
    _dotController.forward();
    
    // Dot animasyonunu tekrarla
    _startDotAnimation();
  }

  void _startDotAnimation() async {
    while (mounted && !_exitController.isCompleted) {
      await Future.delayed(const Duration(milliseconds: 2000));
      if (mounted && !_exitController.isCompleted) {
        _dotController.reset();
        _dotController.forward();
      }
    }
  }

  void _navigateToNextScreen() async {
    // 4 saniye bekle
    await Future.delayed(const Duration(seconds: 4));
    
    if (mounted) {
      // Kullanıcı adı kontrolü yap
      final hasUsername = await UserService.instance.hasUsername();
      
      if (mounted) {
        // Yumuşak çıkış animasyonu
        await _startExitAnimations();
        
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                hasUsername ? const HomeScreen() : const UsernameScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 600),
          ),
        );
      }
    }
  }

  Future<void> _startExitAnimations() async {
    // Çıkış animasyonunu başlat
    _exitController.forward();
    
    // Çıkış animasyonunun bitmesini bekle
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Ek bekleme süresi
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _slideController.dispose();
    _exitController.dispose();
    _textController.dispose();
    _dotController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([_fadeController, _scaleController, _slideController, _exitController, _textController, _dotController]),
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/game_intro/game_intro.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: FadeTransition(
              opacity: _exitController.isCompleted ? _exitAnimation : _fadeAnimation,
              child: ScaleTransition(
                scale: _exitController.isCompleted ? _exitAnimation : _scaleAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                      ),
                      // YÜKLENİYOR... yazısı
                      Positioned(
                        bottom: 120,
                        left: 0,
                        right: 0,
                        child: FadeTransition(
                          opacity: _textAnimation,
                          child: Center(
                            child: Text(
                              'YÜKLENİYOR',
                              style: TextStyle(
                                fontFamily: 'Orbitron',
                                fontSize: 26,
                                fontWeight: FontWeight.w400, // Daha ince
                                color: Colors.white.withOpacity(0.9), // Beyaz renk
                                letterSpacing: 2,
                                                                  shadows: [
                                    Shadow(
                                      color: Colors.white.withOpacity(0.3), // Beyaz glow
                                      blurRadius: 6,
                                      offset: const Offset(0, 0),
                                    ),
                                  ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Nokta animasyonu
                      Positioned(
                        bottom: 90,
                        left: 0,
                        right: 0,
                        child: FadeTransition(
                          opacity: _dotAnimation,
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(3, (index) {
                                return AnimatedBuilder(
                                  animation: _dotController,
                                  builder: (context, child) {
                                    final delay = index * 0.2;
                                    final opacity = _dotAnimation.value > delay 
                                        ? (_dotAnimation.value - delay) / (1 - delay)
                                        : 0.0;
                                    return Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      child: Text(
                                        '.',
                                                                                 style: TextStyle(
                                           fontFamily: 'Orbitron',
                                           fontSize: 28,
                                           fontWeight: FontWeight.w400, // Daha ince
                                           color: Colors.white.withOpacity(0.8 * opacity), // Beyaz renk
                                           shadows: [
                                             Shadow(
                                               color: Colors.white.withOpacity(0.2 * opacity), // Beyaz glow
                                               blurRadius: 6,
                                               offset: const Offset(0, 0),
                                             ),
                                           ],
                                         ),
                                      ),
                                    );
                                  },
                                );
                              }),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
} 