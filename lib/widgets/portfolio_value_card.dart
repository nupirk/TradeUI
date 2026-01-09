import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';

class PortfolioValueCard extends StatelessWidget {
  final double totalValue;
  final double dailyChange;
  final double changePercent;

  const PortfolioValueCard({
    super.key,
    required this.totalValue,
    required this.dailyChange,
    required this.changePercent,
  });

  @override
  Widget build(BuildContext context) {
    /// Determine if the change is positive or negative
    final bool isPositive = dailyChange >= 0;
    final Color changeColor = isPositive ? AppTheme.success : AppTheme.error;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Label
          Text(
            'Total Portfolio Value',
            style: TextStyle(
              color: AppTheme.textSecondaryDark,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '${AppConstants.currencySymbol} ',
                style: const TextStyle(
                  color: AppTheme.textPrimaryDark,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                totalValue.toStringAsFixed(2),
                style: const TextStyle(
                  color: AppTheme.textPrimaryDark,
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// 📈 Change Indicator
          Row(
            children: [
              /// Percentage badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: changeColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPositive ? Icons.trending_up : Icons.trending_down,
                      color: changeColor,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${isPositive ? '+' : ''}${changePercent.toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: changeColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              /// Today's change in currency
              Text(
                'Today (${isPositive ? '+' : ''}${AppConstants.currencySymbol} ${dailyChange.toStringAsFixed(2)})',
                style: TextStyle(
                  color: AppTheme.textSecondaryDark,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
