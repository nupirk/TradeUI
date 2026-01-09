import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'new_strategy_screen.dart';

class StrategiesScreen extends StatefulWidget {
  const StrategiesScreen({super.key});

  @override
  State<StrategiesScreen> createState() => _StrategiesScreenState();
}

class _StrategiesScreenState extends State<StrategiesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _sortBy = 'Performance'; // Sort option

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceDark,
        elevation: 0,
        title: const Text(
          'My Strategies',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          // Sort button
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (value) {
              setState(() {
                _sortBy = value;
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'Performance',
                child: Text('Performance'),
              ),
              const PopupMenuItem(value: 'Name', child: Text('Name')),
              const PopupMenuItem(value: 'Recent', child: Text('Most Recent')),
              const PopupMenuItem(value: 'Profit', child: Text('Total Profit')),
            ],
          ),
          // Search button
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.primary,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Paused'),
            Tab(text: 'Archived'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildStrategyList('active'),
          _buildStrategyList('paused'),
          _buildStrategyList('archived'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NewStrategyScreen()),
          );
        },
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.add),
        label: const Text('New Strategy'),
      ),
    );
  }

  /// Build strategy list for each tab
  Widget _buildStrategyList(String status) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _getStrategyCount(status),
      itemBuilder: (context, index) {
        return _buildStrategyCard(index, status);
      },
    );
  }

  /// Get strategy count based on status
  int _getStrategyCount(String status) {
    switch (status) {
      case 'active':
        return 5;
      case 'paused':
        return 3;
      case 'archived':
        return 8;
      default:
        return 0;
    }
  }

  /// Strategy card widget
  Widget _buildStrategyCard(int index, String status) {
    final isProfit = index % 3 != 0;
    final strategyNames = [
      'NABIL Momentum Bot',
      'Banking Sector DCA',
      'Breakout Hunter Pro',
      'Dividend Capture AI',
      'Mean Reversion Expert',
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: status == 'active'
              ? AppTheme.success.withOpacity(0.3)
              : Colors.white10,
        ),
      ),
      child: Column(
        children: [
          // Header with name and status
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Strategy icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.psychology,
                    color: AppTheme.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),

                // Name and description
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strategyNames[index % strategyNames.length],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'AI-powered momentum strategy',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                // Status badge
                _buildStatusBadge(status),
              ],
            ),
          ),

          // Divider
          Divider(height: 1, color: Colors.white.withOpacity(0.1)),

          // Performance metrics
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildMetric(
                  'Total P&L',
                  '${isProfit ? '+' : '-'}रू ${(12450 + index * 1000).toStringAsFixed(0)}',
                  isProfit ? AppTheme.success : AppTheme.error,
                ),
                const SizedBox(width: 24),
                _buildMetric('Win Rate', '${58 + index * 2}%', Colors.blue),
                const SizedBox(width: 24),
                _buildMetric('Trades', '${42 + index * 5}', Colors.white70),
              ],
            ),
          ),

          // Divider
          Divider(height: 1, color: Colors.white.withOpacity(0.1)),

          // Action buttons
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                if (status == 'active') ...[
                  _buildActionButton(Icons.pause, 'Pause', AppTheme.warning),
                  const SizedBox(width: 8),
                  _buildActionButton(Icons.tune, 'Edit', AppTheme.primary),
                ] else if (status == 'paused') ...[
                  _buildActionButton(
                    Icons.play_arrow,
                    'Resume',
                    AppTheme.success,
                  ),
                  const SizedBox(width: 8),
                  _buildActionButton(Icons.tune, 'Edit', AppTheme.primary),
                ] else ...[
                  _buildActionButton(
                    Icons.restore,
                    'Restore',
                    AppTheme.primary,
                  ),
                ],
                const SizedBox(width: 8),
                _buildActionButton(Icons.analytics, 'Stats', Colors.blue),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.white54),
                  onPressed: () {
                    _showStrategyOptions(context, status);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Status badge
  Widget _buildStatusBadge(String status) {
    Color color;
    IconData icon;
    String label;

    switch (status) {
      case 'active':
        color = AppTheme.success;
        icon = Icons.play_circle_filled;
        label = 'Active';
        break;
      case 'paused':
        color = AppTheme.warning;
        icon = Icons.pause_circle_filled;
        label = 'Paused';
        break;
      case 'archived':
        color = Colors.grey;
        icon = Icons.archive;
        label = 'Archived';
        break;
      default:
        color = Colors.grey;
        icon = Icons.help;
        label = 'Unknown';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  /// Metric display
  Widget _buildMetric(String label, String value, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Action button
  Widget _buildActionButton(IconData icon, String label, Color color) {
    return Expanded(
      child: InkWell(
        onTap: () {
          // TODO: Handle action
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Show strategy options bottom sheet
  void _showStrategyOptions(BuildContext context, String status) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surfaceDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildOptionTile(Icons.visibility, 'View Details', () {}),
              _buildOptionTile(Icons.copy, 'Duplicate', () {}),
              _buildOptionTile(Icons.share, 'Share', () {}),
              if (status != 'archived')
                _buildOptionTile(Icons.archive, 'Archive', () {}),
              _buildOptionTile(
                Icons.delete,
                'Delete',
                () {},
                color: AppTheme.error,
              ),
            ],
          ),
        );
      },
    );
  }

  /// Option tile for bottom sheet
  Widget _buildOptionTile(
    IconData icon,
    String label,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.white),
      title: Text(label, style: TextStyle(color: color ?? Colors.white)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}
