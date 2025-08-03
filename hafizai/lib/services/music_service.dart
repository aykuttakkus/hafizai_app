import 'dart:math';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Müzik sistemi için singleton servis
/// Ana menüde başlar, tüm ekranlarda devam eder
class MusicService {
  static final MusicService _instance = MusicService._internal();
  factory MusicService() => _instance;
  MusicService._internal();

  // Audio player instance
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Müzik durumu
  bool _isMusicEnabled = true;
  double _musicVolume = 0.5; // 50% ses seviyesi
  bool _isPlaying = false;
  
  // Müzik listesi ve kontrol
  final List<String> _musicFiles = [
    'assets/audio/lofi_1.mp3',
    'assets/audio/lofi_2.mp3',
    'assets/audio/lofi_3.mp3',
    'assets/audio/lofi_4.mp3',
    'assets/audio/lofi_5.mp3',
    'assets/audio/lofi_6.mp3',
    'assets/audio/lofi_7.mp3',
    'assets/audio/lofi_8.mp3',
  ];
  
  List<String> _shuffledMusicList = [];
  int _currentMusicIndex = 0;
  
  // Stream controllers
  final ValueNotifier<bool> _isMusicEnabledNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<double> _musicVolumeNotifier = ValueNotifier<double>(0.5); // 50% ses seviyesi
  final ValueNotifier<bool> _isPlayingNotifier = ValueNotifier<bool>(false);
  
  // Getters
  bool get isMusicEnabled => _isMusicEnabled;
  double get musicVolume => _musicVolume;
  bool get isPlaying => _isPlaying;
  ValueNotifier<bool> get isMusicEnabledNotifier => _isMusicEnabledNotifier;
  ValueNotifier<double> get musicVolumeNotifier => _musicVolumeNotifier;
  ValueNotifier<bool> get isPlayingNotifier => _isPlayingNotifier;
  
  /// Servisi başlat
  Future<void> initialize() async {
    print('MusicService: Initializing...');
    await _loadSettings();
    _setupAudioPlayer();
    _shuffleMusicList();
    print('MusicService: Initialized with ${_shuffledMusicList.length} music files');
  }
  
  /// Audio player'ı ayarla
  void _setupAudioPlayer() {
    print('MusicService: Setting up audio player...');
    
    // Müzik bittiğinde sonraki müziği çal
    _audioPlayer.playerStateStream.listen((state) {
      print('MusicService: Player state changed to: ${state.processingState}');
      _isPlaying = state.playing;
      _isPlayingNotifier.value = _isPlaying;
      
      // Müzik bittiğinde sonraki müziği çal
      if (state.processingState == ProcessingState.completed) {
        print('MusicService: Music completed, playing next...');
        _playNextMusic();
      }
    });
    
    print('MusicService: Audio player setup completed');
  }
  
  /// Ayarları yükle
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isMusicEnabled = prefs.getBool('isMusicEnabled') ?? true;
      _musicVolume = prefs.getDouble('musicVolume') ?? 0.5; // Varsayılan 50% ses seviyesi
      
      _isMusicEnabledNotifier.value = _isMusicEnabled;
      _musicVolumeNotifier.value = _musicVolume;
      print('MusicService: Settings loaded - enabled: $_isMusicEnabled, volume: $_musicVolume (${(_musicVolume * 100).round()}%)');
    } catch (e) {
      print('Error loading music settings: $e');
    }
  }
  
  /// Ayarları kaydet
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isMusicEnabled', _isMusicEnabled);
      await prefs.setDouble('musicVolume', _musicVolume);
    } catch (e) {
      print('Error saving music settings: $e');
    }
  }
  
  /// Müzik listesini karıştır
  void _shuffleMusicList() {
    print('MusicService: Shuffling music list...');
    _shuffledMusicList = List.from(_musicFiles);
    
    // Daha iyi random karıştırma için seed kullan
    final random = Random(DateTime.now().millisecondsSinceEpoch);
    _shuffledMusicList.shuffle(random);
    
    _currentMusicIndex = 0;
    print('MusicService: Music list shuffled. Files: $_shuffledMusicList');
    print('MusicService: First music will be: ${_shuffledMusicList.isNotEmpty ? _shuffledMusicList[0] : 'none'}');
  }
  
  /// Müziği başlat
  Future<void> startMusic() async {
    print('MusicService: startMusic called');
    print('MusicService: isMusicEnabled = $_isMusicEnabled');
    print('MusicService: shuffledMusicList length = ${_shuffledMusicList.length}');
    
    if (!_isMusicEnabled || _shuffledMusicList.isEmpty) {
      print('MusicService: Cannot start music - disabled or empty list');
      return;
    }
    
    try {
      // Eğer müzik zaten çalıyorsa durdur
      if (_isPlaying) {
        await _audioPlayer.stop();
        _isPlaying = false;
        _isPlayingNotifier.value = false;
      }
      
      final musicFile = _shuffledMusicList[_currentMusicIndex];
      print('MusicService: Playing music file: $musicFile');
      print('MusicService: Current index: $_currentMusicIndex');
      
      // Ses seviyesini ayarla
      await _audioPlayer.setVolume(_musicVolume);
      print('MusicService: Setting volume to ${(_musicVolume * 100).round()}%');
      
      // Yeni müziği çal
      await _audioPlayer.setAsset(musicFile);
      await _audioPlayer.play();
      
      _isPlaying = true;
      _isPlayingNotifier.value = true;
      print('MusicService: Music started successfully');
    } catch (e) {
      print('Error starting music: $e');
      print('Error details: ${e.toString()}');
    }
  }
  
  /// Müziği durdur
  Future<void> stopMusic() async {
    try {
      await _audioPlayer.stop();
      _isPlaying = false;
      _isPlayingNotifier.value = false;
      print('MusicService: Music stopped');
    } catch (e) {
      print('Error stopping music: $e');
    }
  }
  
  /// Müziği duraklat
  Future<void> pauseMusic() async {
    try {
      await _audioPlayer.pause();
      _isPlaying = false;
      _isPlayingNotifier.value = false;
      print('MusicService: Music paused');
    } catch (e) {
      print('Error pausing music: $e');
    }
  }
  
  /// Müziği devam ettir
  Future<void> resumeMusic() async {
    if (!_isMusicEnabled) return;
    
    try {
      await _audioPlayer.play();
      _isPlaying = true;
      _isPlayingNotifier.value = true;
      print('MusicService: Music resumed');
    } catch (e) {
      print('Error resuming music: $e');
    }
  }
  
  /// Sonraki müziği çal
  void _playNextMusic() {
    _currentMusicIndex++;
    
    // Tüm müzikler bittiyse listeyi yeniden karıştır
    if (_currentMusicIndex >= _shuffledMusicList.length) {
      _shuffleMusicList();
    }
    
    // Müzik açıksa sonraki müziği çal
    if (_isMusicEnabled) {
      startMusic();
    }
  }
  
  /// Müzik açma/kapama
  Future<void> toggleMusic() async {
    _isMusicEnabled = !_isMusicEnabled;
    _isMusicEnabledNotifier.value = _isMusicEnabled;
    
    if (_isMusicEnabled) {
      await startMusic();
    } else {
      await stopMusic();
    }
    
    await _saveSettings();
  }
  
  /// Ses seviyesini ayarla
  Future<void> setVolume(double volume) async {
    _musicVolume = volume.clamp(0.0, 1.0);
    _musicVolumeNotifier.value = _musicVolume;
    
    try {
      await _audioPlayer.setVolume(_musicVolume);
      print('MusicService: Volume set to ${(_musicVolume * 100).round()}%');
    } catch (e) {
      print('Error setting volume: $e');
    }
    
    await _saveSettings();
  }
  
  /// Müzik durumunu güncelle (UI'dan çağrılır)
  Future<void> updateMusicState(bool enabled, double volume) async {
    _isMusicEnabled = enabled;
    _musicVolume = volume.clamp(0.0, 1.0);
    
    _isMusicEnabledNotifier.value = _isMusicEnabled;
    _musicVolumeNotifier.value = _musicVolume;
    
    if (_isMusicEnabled) {
      await setVolume(_musicVolume);
      if (!_isPlaying) {
        await startMusic();
      }
    } else {
      await stopMusic();
    }
    
    await _saveSettings();
  }
  
  /// Basit test fonksiyonu
  Future<void> testSimpleMusic() async {
    print('MusicService: Testing simple music playback...');
    
    try {
      print('MusicService: Testing with first music file...');
      await _audioPlayer.setVolume(_musicVolume);
      await _audioPlayer.setAsset(_musicFiles[0]);
      await _audioPlayer.play();
      
      print('MusicService: Simple test completed successfully');
    } catch (e) {
      print('MusicService: Simple test failed: $e');
    }
  }
  
  /// Test fonksiyonu - müziğin çalıp çalmadığını kontrol et
  Future<void> testMusic() async {
    print('MusicService: Testing music playback...');
    print('MusicService: Current music file: ${_shuffledMusicList[_currentMusicIndex]}');
    print('MusicService: Music enabled: $_isMusicEnabled');
    print('MusicService: Volume: $_musicVolume');
    
    try {
      await startMusic();
      print('MusicService: Test completed');
    } catch (e) {
      print('MusicService: Test failed: $e');
    }
  }

  /// Servisi temizle
  Future<void> dispose() async {
    await _audioPlayer.dispose();
    _isMusicEnabledNotifier.dispose();
    _musicVolumeNotifier.dispose();
    _isPlayingNotifier.dispose();
  }
} 