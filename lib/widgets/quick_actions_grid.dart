import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../screens/new_strategy_screen.dart';
import '../screens/backtest_screen.dart';
import '../screens/research_screen.dart';
import '../screens/manual_trade_screen.dart';

/// 🎯 Quick Actions Grid
/// Shows buttons for common actions: New Strategy, Backtest, Research, Wallet

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              color: AppTheme.textPrimaryDark,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4, // 4 columns
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              _buildActionButton(
                icon: Icons.add_circle,
                label: 'New Strat',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NewStrategyScreen(),
                    ),
                  );
                },
              ),
              _buildActionButton(
                icon: Icons.science,
                label: 'Backtest',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BacktestScreen(),
                    ),
                  );
                },
              ),
              _buildActionButton(
                icon: Icons.newspaper,
                label: 'Research',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResearchScreen(),
                    ),
                  );
                },
              ),
              _buildActionButton(
                icon: Icons.account_balance,
                label: 'Wallet',
                onTap: () {
                  // TODO: Navigate to Wallet screen
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// Icon container
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.surfaceDark,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 24),
          ),

          const SizedBox(height: 8),

          /// Label
          Text(
            label,
            style: TextStyle(
              color: AppTheme.textSecondaryDark,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
