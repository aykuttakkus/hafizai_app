import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Added for SvgPicture
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/animation_constants.dart';
import '../../themes/app_theme.dart';
import '../../widgets/common/app_icon_button.dart';
import '../../../services/user_service.dart';

/// Hafizai oyunu liderlik tablosu ekranı
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<LeaderboardEntry> _allTimeEntries = [];
  List<LeaderboardEntry> _weeklyEntries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadLeaderboardData();
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadLeaderboardData() async {
    setState(() => _isLoading = true);
    try {
      _allTimeEntries = await UserService.instance.getLeaderboard();
      _weeklyEntries = await UserService.instance.getWeeklyLeaderboard();
      
      // Sıralamayı güncelle
      for (int i = 0; i < _weeklyEntries.length; i++) {
        _weeklyEntries[i] = _weeklyEntries[i].copyWith(rank: i + 1);
      }
    } catch (e) {
      print('Error loading leaderboard: $e');
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            if (_isLoading)
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              )
            else
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildLeaderboardList(_allTimeEntries),
                    _buildLeaderboardList(_weeklyEntries),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: SvgPicture.asset(
                'assets/icons/back_icon.svg',
                width: 32,
                height: 32,
                colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Liderlik Tablosu',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: TabBar(
        controller: _tabController,
        indicator: const BoxDecoration(),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey[600],
        tabs: [
          Container(
            width: 160, // Genişliği artırdık
            padding: const EdgeInsets.symmetric(vertical: 12.0), // Boydan kısalttık
            decoration: BoxDecoration(
              color: _tabController.index == 0 ? const Color(0xFF2196F3) : Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black, width: 1),
            ),
            child: Tab(
              child: Text(
                'Tüm Zamanlar',
                style: TextStyle(
                  color: _tabController.index == 0 ? Colors.white : Colors.grey[600],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          Container(
            width: 160, // Genişliği artırdık
            padding: const EdgeInsets.symmetric(vertical: 12.0), // Boydan kısalttık
            decoration: BoxDecoration(
              color: _tabController.index == 1 ? const Color(0xFF2196F3) : Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black, width: 1),
            ),
            child: Tab(
              child: Text(
                'Haftalık',
                style: TextStyle(
                  color: _tabController.index == 1 ? Colors.white : Colors.grey[600],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardList(List<LeaderboardEntry> entries) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          if (entries.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.emoji_events_outlined,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Henüz liderlik tablosu boş',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'İlk tamamlayan sen ol!',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            // Top 3 Podium
            if (entries.length >= 3) _buildPodium(entries.take(3).toList()),
            
            const SizedBox(height: 24),
            
            // Rest of the list
            Expanded(
              child: ListView.builder(
                itemCount: entries.length > 3 ? entries.length - 3 : 0,
                itemBuilder: (context, index) {
                  final entry = entries[index + 3];
                  return _buildLeaderboardItem(entry);
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPodium(List<LeaderboardEntry> topThree) {
    return Container(
      height: 250, // Yüksekliği artır
      padding: const EdgeInsets.all(8), // Padding'i azalt
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (topThree.length > 1) _buildPodiumPlace(topThree[1], 2, 80),
          if (topThree.isNotEmpty) _buildPodiumPlace(topThree[0], 1, 100),
          if (topThree.length > 2) _buildPodiumPlace(topThree[2], 3, 60),
        ],
      ),
    );
  }

  Widget _buildPodiumPlace(LeaderboardEntry entry, int place, double height) {
    final colors = [
      AppColors.iconSelected, // Gold (1st place)
      const Color(0xFFC0C0C0), // Silver (2nd place)
      const Color(0xFFCD7F32), // Bronze (3rd place)
    ];
    
    final icons = [
      Icons.emoji_events,
      Icons.workspace_premium,
      Icons.military_tech,
    ];

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min, // Minimum space kullan
      children: [
        Icon(
          icons[place - 1],
          color: colors[place - 1],
          size: 24, // Icon boyutunu küçült
        ),
        const SizedBox(height: 4), // Space'i azalt
        Text(
          entry.username,
          style: Theme.of(context).textTheme.bodySmall?.copyWith( // Text boyutunu küçült
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        Text(
          entry.formattedTime,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors[place - 1],
            fontWeight: FontWeight.bold,
            fontSize: 10, // Daha küçük font
          ),
        ),
        const SizedBox(height: 4), // Space'i azalt
        Container(
          width: 60,
          height: height,
          decoration: BoxDecoration(
            color: colors[place - 1].withValues(alpha: 0.3),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border.all(color: Colors.black, width: 1),
          ),
          child: Center(
            child: Text(
              '#$place',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: colors[place - 1],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardItem(LeaderboardEntry entry) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Rank
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: Center(
                child: Text(
                  '#${entry.rank}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Username
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.username,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            
            // Score
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF2196F3).withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF2196F3)),
              ),
              child: Text(
                entry.formattedTime,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF2196F3),
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _refreshLeaderboard() async {
    await _loadLeaderboardData();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Liderlik tablosu yenilendi!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
}

 