import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Added for SvgPicture
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../themes/app_theme.dart';


/// Hafizai oyunu ayarlar ekranı
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isSoundEffectsEnabled = true;
  bool _isVibrationEnabled = true;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: AppTheme.backgroundGradient,
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(),
              
              // Settings Content
              Expanded(
                child: _buildSettingsContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: AppColors.buttonBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_back,
                color: AppColors.iconDefault,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'Ayarlar',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Ses Ayarları'),
          const SizedBox(height: 16),
          _buildSettingsCard([
            _buildSoundEffectsToggle(),
          ]),
          
          const SizedBox(height: 32),
          
          _buildSectionTitle('Oyun Ayarları'),
          const SizedBox(height: 16),
          _buildSettingsCard([
            _buildVibrationToggle(),
            _buildDifficultyInfo(),
          ]),
          
          const SizedBox(height: 32),
          
          _buildSectionTitle('Hakkında'),
          const SizedBox(height: 16),
          _buildSettingsCard([
            _buildAboutInfo(),
            _buildVersionInfo(),
          ]),
          
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: AppTheme.cardDecoration,
      child: Column(
        children: children.map((child) {
          final index = children.indexOf(child);
          return Column(
            children: [
              child,
              if (index < children.length - 1)
                const Divider(
                  color: AppColors.gridBorder,
                  height: 1,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }





  Widget _buildSoundEffectsToggle() {
    return _buildToggleItem(
      'Ses Efektleri',
      'Oyun ses efektlerini aç/kapat',
      _isSoundEffectsEnabled,
      (value) {
        setState(() {
          _isSoundEffectsEnabled = value;
        });
        // TODO: Implement sound effects toggle
      },
      const Icon(
        Icons.volume_up,
        color: AppColors.iconDefault,
        size: 20,
      ),
    );
  }

  Widget _buildVibrationToggle() {
    return _buildToggleItem(
      'Titreşim',
      'Dokunmatik geri bildirim',
      _isVibrationEnabled,
      (value) {
        setState(() {
          _isVibrationEnabled = value;
        });
        // TODO: Implement vibration toggle
      },
      const Icon(
        Icons.vibration,
        color: AppColors.iconDefault,
        size: 20,
      ),
    );
  }

  Widget _buildToggleItem(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
    Widget icon,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.iconSelected,
            inactiveThumbColor: AppColors.textDisabled,
            inactiveTrackColor: AppColors.gridBorder,
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyInfo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const Icon(
            Icons.psychology,
            color: AppColors.iconDefault,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Zorluk Seviyesi',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '10 seviyeli progresif zorluk',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Dinamik',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.iconSelected,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutInfo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.iconDefault,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hafizai',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Hafızanı test et, hızını kanıtla!',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVersionInfo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const Icon(
            Icons.build,
            color: AppColors.iconDefault,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Versiyon',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '1.0.0 - İlk Sürüm',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 