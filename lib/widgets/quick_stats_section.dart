import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Quick Stats Section
/// Shows Daily P&L and Total ROI cards

class QuickStatsSection extends StatelessWidget {
  const QuickStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildStatCard(
            icon: Icons.account_balance_wallet,
            iconColor: Colors.blue,
            label: 'Daily P&L',
            value: '+रू 2,840.12',
            changePercent: '+2.4%',
            isPositive: true,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            icon: Icons.show_chart,
            iconColor: Colors.purple,
            label: 'Total ROI',
            value: '+14.5%',
            changePercent: '+1.2%',
            isPositive: true,
          ),
          const SizedBox(width: 12),
          _buildStatCard(
            icon: Icons.trending_up,
            iconColor: Colors.green,
            label: 'Active Trades',
            value: '12',
            changePercent: '+3',
            isPositive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required String changePercent,
    required bool isPositive,
  }) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Icon and change indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Icon container
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),

              /// Change percentage
              Text(
                changePercent,
                style: TextStyle(
                  color: isPositive ? AppTheme.success : AppTheme.error,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Label
          Text(
            label,
            style: TextStyle(
              color: AppTheme.textSecondaryDark,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 4),

          /// Value
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.textPrimaryDark,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
