import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../themes/app_theme.dart';
import '../../../services/user_service.dart';

/// Kullanıcı adı giriş ekranı
class UsernameScreen extends StatefulWidget {
  const UsernameScreen({super.key});

  @override
  State<UsernameScreen> createState() => _UsernameScreenState();
}

class _UsernameScreenState extends State<UsernameScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  final TextEditingController _usernameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _disposed = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startEntryAnimations();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: AnimationConstants.fadeInDuration,
      vsync: this,
    );

    _slideController = AnimationController(
      duration: AnimationConstants.slideInDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: AnimationConstants.opacityHidden,
      end: AnimationConstants.opacityVisible,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: AnimationConstants.fadeAnimationCurve,
    ));

    _slideAnimation = Tween<Offset>(
      begin: AnimationConstants.slideUpBegin,
      end: AnimationConstants.slideUpEnd,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: AnimationConstants.slideAnimationCurve,
    ));
  }

  Future<void> _startEntryAnimations() async {
    if (mounted && !_disposed) {
      _fadeController.forward();
      await Future.delayed(const Duration(milliseconds: 300));
    }
    
    if (mounted && !_disposed) {
      _slideController.forward();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _fadeController.dispose();
    _slideController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  String? _validateUsername(String? value) {
    if (!UserService.instance.isValidUsername(value ?? '')) {
      if (value == null || value.trim().isEmpty) {
        return 'Kullanıcı adı boş olamaz';
      }
      
      if (value.contains(' ')) {
        return 'Kullanıcı adında boşluk kullanılamaz';
      }
      
      if (value.trim().length < 3) {
        return 'Kullanıcı adı en az 3 karakter olmalıdır';
      }
      
      if (value.trim().length > 20) {
        return 'Kullanıcı adı en fazla 20 karakter olabilir';
      }
      
      return 'Kullanıcı adı sadece harf, rakam ve alt çizgi içerebilir';
    }
    
    return null;
  }

  Future<void> _submitUsername() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final username = _usernameController.text.trim();
      
      // Kullanıcı adının benzersiz olup olmadığını kontrol et
      final isUnique = await UserService.instance.isUsernameUnique(username);
      if (!isUnique) {
        if (mounted && !_disposed) {
          setState(() {
            _isLoading = false;
          });
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Bu kullanıcı adı zaten kullanılıyor. Lütfen farklı bir kullanıcı adı seçin.'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      // Kullanıcı adını kaydet
      final success = await UserService.instance.saveUsername(username);
      
      if (mounted && !_disposed) {
        setState(() {
          _isLoading = false;
        });

        if (success) {
          _navigateToHome();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Kullanıcı adı kaydedilemedi. Lütfen tekrar deneyin.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted && !_disposed) {
        setState(() {
          _isLoading = false;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Bir hata oluştu: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _navigateToHome() {
    Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: Listenable.merge([_fadeAnimation, _slideAnimation]),
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo/Title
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
                            const SizedBox(height: 16),
                            Text(
                              'Hafıza Oyunu',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey[600],
                                letterSpacing: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 80),
                      
                      // Username Form
                      SlideTransition(
                        position: _slideAnimation,
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Username Input
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 1,
                                  ),
                                ),
                                child: TextFormField(
                                  controller: _usernameController,
                                  validator: _validateUsername,
                                  decoration: const InputDecoration(
                                    hintText: 'Kullanıcı adınızı girin',
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 16,
                                    ),
                                  ),
                                  textInputAction: TextInputAction.done,
                                  onFieldSubmitted: (_) => _submitUsername(),
                                ),
                              ),
                              
                              const SizedBox(height: 24),
                              
                              // Submit Button
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _submitUsername,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.iconSelected,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                          ),
                                        )
                                      : const Text(
                                          'Başla',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 40),
                      
                      // Info Text
                      SlideTransition(
                        position: _slideAnimation,
                        child: Text(
                          'Kullanıcı adınız oyun içinde görünecek ve liderlik tablosunda yer alacaktır.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
} 