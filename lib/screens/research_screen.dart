import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ResearchScreen extends StatefulWidget {
  const ResearchScreen({super.key});

  @override
  State<ResearchScreen> createState() => _ResearchScreenState();
}

class _ResearchScreenState extends State<ResearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'News',
    'Analysis',
    'Earnings',
    'Technical',
  ];

  @override
  void dispose() {
    _searchController.dispose();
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
          'Research',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // TODO: Open notifications
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          _buildSearchBar(),

          // Category filters
          _buildCategoryFilters(),

          // Market overview section
          _buildMarketOverview(),

          // Research feed
          Expanded(child: _buildResearchFeed()),
        ],
      ),
    );
  }

  /// Search bar widget
  Widget _buildSearchBar() {
    return Container(
      color: AppTheme.surfaceDark,
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Search stocks, news, analysis...',
          hintStyle: const TextStyle(color: Colors.white38),
          prefixIcon: const Icon(Icons.search, color: Colors.white54),
          filled: true,
          fillColor: AppTheme.backgroundDark,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        onChanged: (value) {
          // TODO: Implement search
        },
      ),
    );
  }

  /// Category filter chips
  Widget _buildCategoryFilters() {
    return Container(
      color: AppTheme.surfaceDark,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _categories.map((category) {
            final isSelected = _selectedCategory == category;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? AppTheme.primary : Colors.white24,
                    ),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontSize: 14,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  /// Market overview with key indices
  Widget _buildMarketOverview() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary.withOpacity(0.2),
            AppTheme.success.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'NEPSE Index',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text(
                '2,145.67',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '+2.45%',
                  style: TextStyle(
                    color: AppTheme.success,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildIndexMini('Turnover', 'रू 3.2B', AppTheme.warning),
              const SizedBox(width: 16),
              _buildIndexMini('Volume', '12.5M', Colors.blue),
              const SizedBox(width: 16),
              _buildIndexMini('Trades', '42,156', Colors.purple),
            ],
          ),
        ],
      ),
    );
  }

  /// Mini index display
  Widget _buildIndexMini(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// Research feed with news and analysis
  Widget _buildResearchFeed() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 15, // Example: 15 research items
      itemBuilder: (context, index) {
        return _buildResearchItem(index);
      },
    );
  }

  /// Individual research item
  Widget _buildResearchItem(int index) {
    final types = ['News', 'Analysis', 'Earnings', 'Technical'];
    final type = types[index % types.length];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Category badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getCategoryColor(type).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  type,
                  style: TextStyle(
                    color: _getCategoryColor(type),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${index + 1}h ago',
                style: const TextStyle(color: Colors.white38, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Title
          Text(
            _getResearchTitle(type, index),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),

          // Description
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 13,
              height: 1.5,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),

          // Footer with stock tags and actions
          Row(
            children: [
              // Stock tags
              if (index % 2 == 0) ...[
                _buildStockTag('NABIL'),
                const SizedBox(width: 6),
                _buildStockTag('NICA'),
              ],
              const Spacer(),

              // Actions
              IconButton(
                icon: const Icon(Icons.bookmark_border, size: 20),
                color: Colors.white54,
                onPressed: () {
                  // TODO: Bookmark research
                },
              ),
              IconButton(
                icon: const Icon(Icons.share, size: 20),
                color: Colors.white54,
                onPressed: () {
                  // TODO: Share research
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Stock tag widget
  Widget _buildStockTag(String symbol) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
      ),
      child: Text(
        symbol,
        style: TextStyle(
          color: AppTheme.primary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// Get color for category
  Color _getCategoryColor(String type) {
    switch (type) {
      case 'News':
        return Colors.blue;
      case 'Analysis':
        return Colors.purple;
      case 'Earnings':
        return AppTheme.success;
      case 'Technical':
        return AppTheme.warning;
      default:
        return Colors.grey;
    }
  }

  /// Get research title based on type
  String _getResearchTitle(String type, int index) {
    switch (type) {
      case 'News':
        return 'NEPSE crosses 2,100 mark amid strong buying in banking stocks';
      case 'Analysis':
        return 'Technical Analysis: NABIL showing bullish pattern formation';
      case 'Earnings':
        return 'Q4 Earnings: Banking sector reports 18% YoY growth';
      case 'Technical':
        return 'Support levels identified for top 10 banking stocks';
      default:
        return 'Market Update: Daily trading summary and insights';
    }
  }
}
