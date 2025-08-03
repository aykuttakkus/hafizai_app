import 'package:flutter/material.dart';

/// Hafizai oyunu animasyon sabitleri
class AnimationConstants {
  // Temel Animasyon Süreleri (milliseconds)
  static const Duration diceFlipDuration = Duration(milliseconds: 200);
  static const Duration diceRotationDuration = Duration(milliseconds: 300);
  static const Duration bonusViewShowDuration = Duration(seconds: 10);
  static const Duration timerAlertBlinkDuration = Duration(milliseconds: 500);
  static const Duration levelCompleteAnimationDuration = Duration(seconds: 1);
  static const Duration puzzleGridFadeDuration = Duration(milliseconds: 300);

  // Screen Transition Durations
  static const Duration screenTransitionDuration = Duration(milliseconds: 350);
  static const Duration splashScreenDuration = Duration(seconds: 2);
  static const Duration loadingIndicatorDuration = Duration(milliseconds: 1500);

  // UI Element Animations
  static const Duration buttonPressDuration = Duration(milliseconds: 150);
  static const Duration iconHighlightDuration = Duration(milliseconds: 200);
  static const Duration tooltipDuration = Duration(milliseconds: 300);
  static const Duration modalSlideUpDuration = Duration(milliseconds: 400);

  // Game Specific Animations
  static const Duration zoomInDuration = Duration(milliseconds: 600);
  static const Duration slideInDuration = Duration(milliseconds: 500);
  static const Duration fadeInDuration = Duration(milliseconds: 400);
  static const Duration fadeOutDuration = Duration(milliseconds: 300);

  // Alert ve Feedback Animations
  static const Duration successAnimationDuration = Duration(milliseconds: 800);
  static const Duration errorShakeDuration = Duration(milliseconds: 600);
  static const Duration pulseAnimationDuration = Duration(milliseconds: 1000);
  static const Duration shimmerDuration = Duration(milliseconds: 1500);

  // Easing Curves
  static const Curve diceAnimationCurve = Curves.easeInOut;
  static const Curve alertBlinkCurve = Curves.elasticInOut;
  static const Curve screenTransitionCurve = Curves.easeInOutCubic;
  static const Curve buttonPressCurve = Curves.easeOut;
  static const Curve fadeAnimationCurve = Curves.easeInOut;
  static const Curve slideAnimationCurve = Curves.easeOutBack;
  static const Curve bounceAnimationCurve = Curves.bounceOut;

  // Animation Intervals
  static const double animationBeginValue = 0.0;
  static const double animationEndValue = 1.0;
  static const double animationMidValue = 0.5;

  // Rotation Angles (radians)
  static const double rotation90Degrees = 1.5708; // π/2
  static const double rotation180Degrees = 3.1416; // π
  static const double rotation270Degrees = 4.7124; // 3π/2
  static const double rotation360Degrees = 6.2832; // 2π

  // Scale Values
  static const double scaleMin = 0.8;
  static const double scaleNormal = 1.0;
  static const double scaleMax = 1.2;

  // Opacity Values
  static const double opacityHidden = 0.0;
  static const double opacityVisible = 1.0;
  static const double opacityDisabled = 0.3;
  static const double opacityHighlight = 0.8;

  // Tween Begin/End Values
  static const Offset slideUpBegin = Offset(0.0, 1.0);
  static const Offset slideUpEnd = Offset.zero;
  static const Offset slideDownBegin = Offset(0.0, -1.0);
  static const Offset slideDownEnd = Offset.zero;
  static const Offset slideLeftBegin = Offset(-1.0, 0.0);
  static const Offset slideLeftEnd = Offset.zero;
  static const Offset slideRightBegin = Offset(1.0, 0.0);
  static const Offset slideRightEnd = Offset.zero;

  // Stagger Delays (for sequential animations)
  static const Duration staggerDelay = Duration(milliseconds: 100);
  static const Duration gridStaggerDelay = Duration(milliseconds: 50);
  static const Duration diceStaggerDelay = Duration(milliseconds: 25);

  // Physics Simulations
  static const SpringDescription springDescription = SpringDescription(
    mass: 1.0,
    stiffness: 500.0,
    damping: 20.0,
  );

  // Animation Controllers
  static const double animationLowerBound = 0.0;
  static const double animationUpperBound = 1.0;

  // FPS ve Performance
  static const int targetFrameRate = 60;
  static const double frameTimeThreshold = 16.67; // 1000ms/60fps

  // Özel Animasyon Kombinasyonları
  static const Duration diceTapFeedback = Duration(milliseconds: 100);
  static const Duration diceSelectionHighlight = Duration(milliseconds: 250);
  static const Duration gridRefreshAnimation = Duration(milliseconds: 600);
  static const Duration levelTransition = Duration(milliseconds: 800);
} 