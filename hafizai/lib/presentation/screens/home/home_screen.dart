import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Added for SvgPicture
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../themes/app_theme.dart';
import '../../../services/user_service.dart';
import '../../../services/music_service.dart';

/// Hafizai oyunu ana menü ekranı
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _staggerController;
  late Animation<Offset> _slideAnimation;
  late List<Animation<double>> _staggerAnimations;
  
  bool _disposed = false;
  String? _username;
  
  // Müzik servisi
  final MusicService _musicService = MusicService();

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startEntryAnimations();
    _loadUsername();
    _startMusic();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: AnimationConstants.slideInDuration,
      vsync: this,
    );

    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: AnimationConstants.slideUpBegin,
      end: AnimationConstants.slideUpEnd,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: AnimationConstants.slideAnimationCurve,
    ));

    // Basitleştirilmiş animasyonlar (interval sorununu önlemek için)
    _staggerAnimations = List.generate(4, (index) {      
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: _staggerController,
        curve: Curves.easeInOut, // Basit curve kullan
      ));
    });
  }

  Future<void> _startEntryAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    if (_disposed) return;
    
    if (!_disposed) _slideController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    if (_disposed) return;
    
    if (!_disposed) _staggerController.forward();
  }

  Future<void> _loadUsername() async {
    try {
      final username = await UserService.instance.getUsername();
      if (mounted && !_disposed) {
        setState(() {
          _username = username;
        });
        
        // Eğer kullanıcı adı yoksa username screen'e yönlendir
        if (username == null || username.isEmpty) {
          Navigator.of(context).pushReplacementNamed('/username');
        }
      }
    } catch (e) {
      print('Error loading username: $e');
      // Hata durumunda da username screen'e yönlendir
      if (mounted && !_disposed) {
        Navigator.of(context).pushReplacementNamed('/username');
      }
    }
  }

  void _startMusic() async {
    // Ana menü açıldığında müziği başlat
    print('HomeScreen: Starting music...');
    
    // Kısa bir delay ekle (animasyonların başlaması için)
    await Future.delayed(const Duration(milliseconds: 1000));
    
    if (mounted && !_disposed) {
      print('HomeScreen: Calling music service startMusic...');
      // Random müzik başlat
      await _musicService.startMusic();
      print('HomeScreen: Music started successfully');
    } else {
      print('HomeScreen: Widget disposed, cannot start music');
    }
  }



  @override
  void dispose() {
    _disposed = true;
    _slideController.dispose();
    _staggerController.dispose();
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
              // Username Header
              if (_username != null) _buildUsernameHeader(),
              
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // App Title
                      SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            Text(
                              'HAFIZAI',
                              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 3.0,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 80),
                      
                      // Ana Menu Icons
                      Column(
                        children: [
                          // Üst Row: Leaderboard ve Müzik
                          AnimatedBuilder(
                            animation: _staggerController,
                            builder: (context, child) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Müzik Icon
                                  ValueListenableBuilder<bool>(
                                    valueListenable: _musicService.isMusicEnabledNotifier,
                                    builder: (context, isEnabled, child) {
                                      return _buildAnimatedIcon(
                                        animation: _staggerAnimations[0],
                                        iconKey: 'music',
                                        onTap: _onMusicTap,
                                        opacity: isEnabled ? 1.0 : 0.3,
                                      );
                                    },
                                  ),
                                  
                                  const SizedBox(width: 60),
                                  
                                  // Leaderboard Icon
                                  _buildAnimatedIcon(
                                    animation: _staggerAnimations[1],
                                    iconKey: 'leaderboard',
                                    onTap: _onLeaderboardTap,
                                  ),
                                ],
                              );
                            },
                          ),
                          
                          const SizedBox(height: 60),
                          
                          // Play Button (Ana Buton)
                          AnimatedBuilder(
                            animation: _staggerAnimations[2],
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _staggerAnimations[2].value,
                                child: Opacity(
                                  opacity: _staggerAnimations[2].value,
                                  child: _buildPlayButton(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 60),
                      
                      // Zar İkonu (Dice Icon) - Version yazısının yerine
                      SlideTransition(
                        position: _slideAnimation,
                        child: _buildDiceButton(),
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

  Widget _buildUsernameHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        border: Border(
          bottom: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.person,
            color: Colors.grey[600],
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            '$_username',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedIcon({
    required Animation<double> animation,
    String? iconKey,
    IconData? icon,
    required VoidCallback onTap,
    double opacity = 1.0,
  }) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.scale(
          scale: animation.value,
          child: Opacity(
            opacity: animation.value * opacity,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.buttonBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _buildSafeSvgIcon(iconKey, 80, 80),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlayButton() {
    return GestureDetector(
      onTap: _onPlayTap,
      child: _buildSafeSvgIcon('play', 160, 160),
    );
  }

  Widget _buildDiceButton() {
    return GestureDetector(
      onTap: _onDiceTap,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.casino, // Material Design casino/dice icon
              size: 16,
              color: Colors.black54,
            ),
            const SizedBox(width: 4),
            Text(
              'Zar Tanıtım',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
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

  // Event Handlers
  void _onPlayTap() {
    Navigator.of(context).pushNamed('/level-selection');
  }

  void _onDiceTap() {
    // Zar tanıtma ekranına yönlendir
    // Şimdilik sadece bir dialog göster
    _showDiceInfoDialog();
  }

  void _onSettingsTap() {
    Navigator.of(context).pushNamed('/settings');
  }

  void _onMusicTap() {
    _showMusicSettingsDialog();
  }

  void _onLeaderboardTap() {
    Navigator.of(context).pushNamed('/leaderboard');
  }

  void _showDiceInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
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
                'Zar Tanıtma',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Zar İkonu
              Icon(
                Icons.casino,
                size: 60,
                color: Colors.black,
              ),
              
              const SizedBox(height: 20),
              
              // Açıklama
              Text(
                'Zar tanıtma ekranı yakında eklenecek!',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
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