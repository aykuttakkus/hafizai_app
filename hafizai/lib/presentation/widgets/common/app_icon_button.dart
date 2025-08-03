import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../../core/constants/app_constants.dart';

/// Basit SVG tabanlı buton widget'ı
class SvgButton extends StatelessWidget {
  final String svgPath;
  final VoidCallback onTap;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final String? tooltip;

  const SvgButton({
    super.key,
    required this.svgPath,
    required this.onTap,
    this.size = 24.0,
    this.color,
    this.backgroundColor,
    this.padding,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? AppColors.iconDefault;
    final effectiveBackgroundColor = backgroundColor ?? AppColors.buttonBackground;
    final effectivePadding = padding ?? const EdgeInsets.all(8.0);

    Widget button = GestureDetector(
      onTap: onTap,
      child: Container(
        padding: effectivePadding,
        decoration: BoxDecoration(
          color: effectiveBackgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: SvgPicture.asset(
          svgPath,
          width: size,
          height: size,
        ),
      ),
    );

    return tooltip != null
        ? Tooltip(
            message: tooltip!,
            child: button,
          )
        : button;
  }
}

/// İkonKey ile SVG buton
class IconKeyButton extends StatelessWidget {
  final String iconKey;
  final VoidCallback onTap;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final String? tooltip;

  const IconKeyButton({
    super.key,
    required this.iconKey,
    required this.onTap,
    this.size = 24.0,
    this.color,
    this.backgroundColor,
    this.padding,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final svgPath = AppConstants.iconPaths[iconKey];
    if (svgPath == null) {
      // Fallback to Material icon
      final iconMap = {
        'play': Icons.play_arrow,
        'settings': Icons.settings,
        'leaderboard': Icons.leaderboard,

        'pause': Icons.pause,
        'flip': Icons.refresh,
        'bonusView': Icons.visibility,
        'timer': Icons.timer,
        'resume': Icons.play_arrow,
        'home': Icons.home,
        'retry': Icons.refresh,
        'back': Icons.arrow_back,
      };
      
      final icon = iconMap[iconKey] ?? Icons.help_outline;
      return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: padding ?? const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.buttonBackground,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: size,
            color: color ?? AppColors.iconDefault,
          ),
        ),
      );
    }

    return SvgButton(
      svgPath: svgPath,
      onTap: onTap,
      size: size,
      color: color,
      backgroundColor: backgroundColor,
      padding: padding,
      tooltip: tooltip,
    );
  }
} 