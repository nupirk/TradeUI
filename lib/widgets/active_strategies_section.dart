import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Shows horizontally scrollable strategy cards

class ActiveStrategiesSection extends StatelessWidget {
  const ActiveStrategiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header with "View All" button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Active Strategies',
                style: TextStyle(
                  color: AppTheme.textPrimaryDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextButton(
                onPressed: () {
                  // TODO: Navigate to all strategies
                },
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: AppTheme.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        /// Horizontal scrolling cards
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildStrategyCard(
                name: 'Alpha Bot',
                asset: 'NABIL / NPR',
                profit: 1240.50,
                profitPercent: 5.2,
                isActive: true,
                assetIcon: Icons.account_balance,
                iconColor: Colors.orange,
              ),
              const SizedBox(width: 12),
              _buildStrategyCard(
                name: 'Mean Reversion',
                asset: 'NICA / NPR',
                profit: 320.10,
                profitPercent: -1.1,
                isActive: false,
                assetIcon: Icons.business,
                iconColor: Colors.blue,
              ),
              const SizedBox(width: 12),
              _buildStrategyCard(
                name: 'Momentum Play',
                asset: 'NRIC / NPR',
                profit: 850.30,
                profitPercent: 3.8,
                isActive: true,
                assetIcon: Icons.trending_up,
                iconColor: Colors.green,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStrategyCard({
    required String name,
    required String asset,
    required double profit,
    required double profitPercent,
    required bool isActive,
    required IconData assetIcon,
    required Color iconColor,
  }) {
    final bool isProfit = profit >= 0;

    return Container(
      width: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Status badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(assetIcon, color: iconColor, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: AppTheme.textPrimaryDark,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        asset,
                        style: TextStyle(
                          color: AppTheme.textSecondaryDark,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              /// Status indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppTheme.success.withOpacity(0.1)
                      : AppTheme.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.success : AppTheme.warning,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isActive ? 'Active' : 'Holding',
                      style: TextStyle(
                        color: isActive ? AppTheme.success : AppTheme.warning,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Spacer(),

          /// Profit display
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TOTAL PROFIT',
                    style: TextStyle(
                      color: AppTheme.textSecondaryDark,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'रू ${profit.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: AppTheme.textPrimaryDark,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Text(
                '${isProfit ? '+' : ''}${profitPercent.toStringAsFixed(1)}%',
                style: TextStyle(
                  color: isProfit ? AppTheme.success : AppTheme.error,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Mini chart visualization
          Row(
            children: List.generate(6, (index) {
              final heights = [0.4, 0.6, 0.3, 0.8, 0.5, isProfit ? 0.9 : 0.2];
              return Expanded(
                child: Container(
                  height: 32 * heights[index],
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: (isProfit ? AppTheme.success : AppTheme.error)
                        .withOpacity(index == 5 ? 1.0 : 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
