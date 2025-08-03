import 'package:flutter/material.dart';
import 'dart:async';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';

/// Hafizai oyunu zamanlayıcı widget'ı
class TimerWidget extends StatefulWidget {
  final int remainingTime; // saniye
  final int totalTime; // toplam süre
  final VoidCallback onTimeUp;
  final bool showWarning; // Son 10 saniye uyarısı
  final bool isPaused; // Pause durumu

  const TimerWidget({
    super.key,
    required this.remainingTime,
    required this.totalTime,
    required this.onTimeUp,
    this.showWarning = true,
    this.isPaused = false,
  });

  @override
  State<TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<TimerWidget>
    with TickerProviderStateMixin {
  late AnimationController _blinkController;
  late AnimationController _pulseController;
  late Animation<double> _blinkAnimation;
  late Animation<double> _pulseAnimation;
  
  Timer? _timer;
  int _currentTime = 0;
  bool _isWarningActive = false;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _currentTime = widget.remainingTime;
    _isPaused = widget.isPaused;
    _initializeAnimations();
    _startTimer();
  }

  @override
  void didUpdateWidget(TimerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.remainingTime != widget.remainingTime) {
      _currentTime = widget.remainingTime;
      _checkWarningState();
    }
    if (oldWidget.isPaused != widget.isPaused) {
      _isPaused = widget.isPaused;
      print('Timer pause state changed: $_isPaused');
    }
  }

  void _initializeAnimations() {
    // Blink animasyonu (son 10 saniye uyarısı)
    _blinkController = AnimationController(
      duration: AnimationConstants.timerAlertBlinkDuration,
      vsync: this,
    );

    // Pulse animasyonu
    _pulseController = AnimationController(
      duration: AnimationConstants.pulseAnimationDuration,
      vsync: this,
    );

    _blinkAnimation = Tween<double>(
      begin: 1.0,
      end: 0.3,
    ).animate(CurvedAnimation(
      parent: _blinkController,
      curve: AnimationConstants.alertBlinkCurve,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      
      // Pause durumundaysa sayımı atla
      if (_isPaused) {
        print('Timer paused, not counting down');
        return;
      }
      
      setState(() {
        if (_currentTime > 0) {
          _currentTime--;
          _checkWarningState();
          print('Timer: $_currentTime seconds remaining');
        } else {
          timer.cancel();
          widget.onTimeUp();
        }
      });
    });
  }

  void _checkWarningState() {
    // Warning efektleri devre dışı bırakıldı
    // Kırmızı efekt yok
    return;
  }

  void _startWarningAnimations() {
    _blinkController.repeat(reverse: true);
    _pulseController.repeat(reverse: true);
  }

  void _stopWarningAnimations() {
    _blinkController.stop();
    _pulseController.stop();
    _blinkController.reset();
    _pulseController.reset();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _blinkController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_blinkAnimation, _pulseAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _isWarningActive ? _pulseAnimation.value : 1.0,
          child: Opacity(
            opacity: _isWarningActive ? _blinkAnimation.value : 1.0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _isWarningActive 
                    ? AppColors.timerWarning.withValues(alpha: 0.2)
                    : const Color(0xFF000739),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _isWarningActive 
                      ? AppColors.timerWarning 
                      : AppColors.gridBorder,
                  width: _isWarningActive ? 2 : 1,
                ),
                boxShadow: _isWarningActive 
                    ? [
                        BoxShadow(
                          color: AppColors.timerWarning.withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 0),
                        ),
                      ]
                    : [
                        const BoxShadow(
                          color: AppColors.shadowLight,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.timer,
                    size: 16,
                    color: _isWarningActive 
                        ? AppColors.timerWarning 
                        : AppColors.iconDefault,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _formatTime(_currentTime),
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: _isWarningActive 
                          ? AppColors.timerWarning 
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  /// External methods
  void pauseTimer() {
    _timer?.cancel();
  }

  void resumeTimer() {
    if (_currentTime > 0) {
      _startTimer();
    }
  }

  void resetTimer(int newTime) {
    _timer?.cancel();
    setState(() {
      _currentTime = newTime;
      _isWarningActive = false;
    });
    _stopWarningAnimations();
    _startTimer();
  }

  void addTime(int additionalSeconds) {
    setState(() {
      _currentTime += additionalSeconds;
      _checkWarningState();
    });
  }

  int get currentTime => _currentTime;
  bool get isWarning => _isWarningActive;
}

/// Compact timer widget (küçük görünüm için)
class CompactTimerWidget extends StatelessWidget {
  final int remainingTime;
  final bool showWarning;

  const CompactTimerWidget({
    super.key,
    required this.remainingTime,
    this.showWarning = true,
  });

  @override
  Widget build(BuildContext context) {
    final isWarning = showWarning && remainingTime <= 10;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isWarning 
            ? AppColors.timerWarning.withValues(alpha: 0.2)
            : AppColors.backgroundSecondary.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: isWarning ? AppColors.timerWarning : AppColors.gridBorder,
        ),
      ),
      child: Text(
        _formatTime(remainingTime),
        style: TextStyle(
          color: isWarning ? AppColors.timerWarning : AppColors.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          fontFamily: 'monospace',
        ),
      ),
    );
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}

/// Progress timer widget (ilerleme çubuğu ile)
class ProgressTimerWidget extends StatelessWidget {
  final int remainingTime;
  final int totalTime;
  final bool showWarning;

  const ProgressTimerWidget({
    super.key,
    required this.remainingTime,
    required this.totalTime,
    this.showWarning = true,
  });

  @override
  Widget build(BuildContext context) {
    final progress = remainingTime / totalTime;
    final isWarning = showWarning && remainingTime <= 10;
    
    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AppColors.backgroundSecondary,
          valueColor: AlwaysStoppedAnimation<Color>(
            isWarning ? AppColors.timerWarning : AppColors.iconSelected,
          ),
        ),
        const SizedBox(height: 4),
        CompactTimerWidget(
          remainingTime: remainingTime,
          showWarning: showWarning,
        ),
      ],
    );
  }
} 