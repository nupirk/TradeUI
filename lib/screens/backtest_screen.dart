import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BacktestScreen extends StatefulWidget {
  const BacktestScreen({super.key});

  @override
  State<BacktestScreen> createState() => _BacktestScreenState();
}

class _BacktestScreenState extends State<BacktestScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedTimeRange = '1M'; // Selected time range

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
          'Backtest Results',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Share backtest results
            },
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              // TODO: Export backtest data
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppTheme.primary,
          tabs: const [
            Tab(text: 'Performance'),
            Tab(text: 'Trades'),
            Tab(text: 'Analysis'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Time range selector
          _buildTimeRangeSelector(),

          // Tab views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPerformanceTab(),
                _buildTradesTab(),
                _buildAnalysisTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Time range selector buttons
  Widget _buildTimeRangeSelector() {
    return Container(
      color: AppTheme.surfaceDark,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Text(
            'Period: ',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(width: 12),
          ...['1W', '1M', '3M', '6M', '1Y', 'All'].map(
            (range) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedTimeRange = range;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _selectedTimeRange == range
                        ? AppTheme.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _selectedTimeRange == range
                          ? AppTheme.primary
                          : Colors.white24,
                    ),
                  ),
                  child: Text(
                    range,
                    style: TextStyle(
                      color: _selectedTimeRange == range
                          ? Colors.white
                          : Colors.white70,
                      fontSize: 13,
                      fontWeight: _selectedTimeRange == range
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Performance tab with chart and metrics
  Widget _buildPerformanceTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Equity curve chart (placeholder)
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: AppTheme.surfaceDark,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.show_chart,
                    size: 64,
                    color: AppTheme.primary.withOpacity(0.3),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Equity Curve Chart',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '(Chart library integration pending)',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.3),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Key performance metrics
          const Text(
            'Key Metrics',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // Metrics grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2,
            children: [
              _buildMetricCard('Total Return', '+45.8%', AppTheme.success),
              _buildMetricCard('Sharpe Ratio', '1.85', Colors.blue),
              _buildMetricCard('Max Drawdown', '-12.4%', AppTheme.error),
              _buildMetricCard('Win Rate', '62.5%', AppTheme.success),
              _buildMetricCard('Profit Factor', '2.15', Colors.blue),
              _buildMetricCard('Avg Win/Loss', '1.8', AppTheme.warning),
            ],
          ),
        ],
      ),
    );
  }

  /// Metric card widget
  Widget _buildMetricCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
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
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Trades tab showing all executed trades
  Widget _buildTradesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10, // Example: 10 trades
      itemBuilder: (context, index) {
        final isWin = index % 3 != 0; // Simulate wins and losses
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceDark,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isWin
                  ? AppTheme.success.withOpacity(0.3)
                  : AppTheme.error.withOpacity(0.3),
            ),
          ),
          child: Row(
            children: [
              // Trade icon
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: (isWin ? AppTheme.success : AppTheme.error)
                      .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isWin ? Icons.trending_up : Icons.trending_down,
                  color: isWin ? AppTheme.success : AppTheme.error,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),

              // Trade details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NABIL - ${isWin ? 'Long' : 'Short'}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Entry: रू 1,${220 + index * 10} • Exit: रू 1,${240 + index * 10}',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              // P&L
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${isWin ? '+' : '-'}रू ${(1200 + index * 100).toStringAsFixed(0)}',
                    style: TextStyle(
                      color: isWin ? AppTheme.success : AppTheme.error,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${isWin ? '+' : '-'}${(3.5 + index * 0.5).toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: isWin ? AppTheme.success : AppTheme.error,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// Analysis tab with detailed statistics
  Widget _buildAnalysisTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAnalysisSection('Trading Statistics', [
            _buildAnalysisRow('Total Trades', '156'),
            _buildAnalysisRow('Winning Trades', '98'),
            _buildAnalysisRow('Losing Trades', '58'),
            _buildAnalysisRow('Avg Trade Duration', '3.2 days'),
          ]),

          const SizedBox(height: 20),

          _buildAnalysisSection('Returns Analysis', [
            _buildAnalysisRow('Total Return', '+45.8%'),
            _buildAnalysisRow('Annual Return', '+28.5%'),
            _buildAnalysisRow('Monthly Return', '+2.1%'),
            _buildAnalysisRow('Best Month', '+12.4%'),
            _buildAnalysisRow('Worst Month', '-5.8%'),
          ]),

          const SizedBox(height: 20),

          _buildAnalysisSection('Risk Metrics', [
            _buildAnalysisRow('Volatility', '18.5%'),
            _buildAnalysisRow('Sharpe Ratio', '1.85'),
            _buildAnalysisRow('Sortino Ratio', '2.34'),
            _buildAnalysisRow('Max Drawdown', '-12.4%'),
            _buildAnalysisRow('Recovery Time', '18 days'),
          ]),
        ],
      ),
    );
  }

  /// Analysis section container
  Widget _buildAnalysisSection(String title, List<Widget> rows) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...rows,
        ],
      ),
    );
  }

  /// Analysis row with label and value
  Widget _buildAnalysisRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
