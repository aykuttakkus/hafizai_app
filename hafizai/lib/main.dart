import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/constants/app_constants.dart';
import 'core/constants/app_colors.dart';
import 'presentation/themes/app_theme.dart';
import 'presentation/screens/auth/username_screen.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/game/game_screen.dart';
import 'presentation/screens/settings/settings_screen.dart';
import 'presentation/screens/leaderboard/leaderboard_screen.dart';
import 'presentation/screens/level_selection/level_selection_screen.dart';
import 'presentation/screens/game_intro/game_intro_screen.dart';
import 'services/user_service.dart';
import 'services/music_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Flutter'ın kendi splash screen'ini devre dışı bırak
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
  ));
  
  // Müzik servisini başlat
  await MusicService().initialize();
  
  // Uygulamayı başlat
  runApp(const HafizaiApp());
}

/// Hafizai oyunu ana uygulama sınıfı
class HafizaiApp extends StatelessWidget {
  const HafizaiApp({super.key});

  @override
  Widget build(BuildContext context) {
    print('HafizaiApp build called'); // Debug print
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      
      // Tema Konfigürasyonu
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      
      // Splash screen'i devre dışı bırak
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            viewInsets: EdgeInsets.zero,
            viewPadding: EdgeInsets.zero,
          ),
          child: child!,
        );
      },
      
      // Navigation
      home: const SplashScreen(),
      routes: _buildRoutes(),
      
      // Fallback route handler
      onUnknownRoute: (settings) {
        print('Unknown route: ${settings.name}'); // Debug print
        return MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        );
      },
    );
  }

  /// Uygulama route'larını tanımla
  Map<String, WidgetBuilder> _buildRoutes() {
    print('Building routes'); // Debug print
    return {
      '/username': (context) {
        print('Navigating to username screen'); // Debug print
        return const UsernameScreen();
      },
      '/home': (context) {
        print('Navigating to home screen'); // Debug print
        return const HomeScreen();
      },
      '/level-selection': (context) => const LevelSelectionScreen(),
      '/game': (context) {
        final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
        final level = args?['level'] as int?;
        return GameScreen(level: level);
      },
      '/settings': (context) => const SettingsScreen(),
      '/leaderboard': (context) => const LeaderboardScreen(),
    };
  }
}

/// Özel Splash Screen Widget'ı
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _slideController;
  late AnimationController _exitController;
  
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _exitAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
    _navigateToNextScreen();
  }

  void _initializeAnimations() {
    // Fade in animasyonu
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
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
      begin: 0.9, // Daha az küçültme
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOutCubic, // Daha yumuşak curve
    ));

    // Slide animasyonu - ortadan yumuşak giriş
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1), // Daha az mesafe
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack, // Daha yumuşak curve
    ));

    // Çıkış animasyonu
    _exitController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _exitAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _exitController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimations() async {
    // Animasyonları daha yumuşak sırayla başlat
    await Future.delayed(const Duration(milliseconds: 200));
    _fadeController.forward();
    
    await Future.delayed(const Duration(milliseconds: 300));
    _scaleController.forward();
    
    await Future.delayed(const Duration(milliseconds: 200));
    _slideController.forward();
  }

  void _navigateToNextScreen() async {
    // 5 saniye bekle (daha uzun)
    await Future.delayed(const Duration(seconds: 5));
    
    if (mounted) {
      // Yumuşak çıkış animasyonu
      await _startExitAnimations();
      
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const GameIntroScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  Future<void> _startExitAnimations() async {
    // Çıkış animasyonunu başlat
    _exitController.forward();
    
    // Çıkış animasyonunun bitmesini bekle
    await Future.delayed(const Duration(milliseconds: 1200));
    
    // Ek bekleme süresi
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _slideController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([_fadeController, _scaleController, _slideController, _exitController]),
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assets/images/splash.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: FadeTransition(
              opacity: _exitController.isCompleted ? _exitAnimation : _fadeAnimation,
              child: ScaleTransition(
                scale: _exitController.isCompleted ? _exitAnimation : _scaleAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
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


