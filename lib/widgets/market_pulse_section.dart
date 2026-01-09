import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// 📈 Market Pulse Section
/// Shows current prices of popular stocks/assets

class MarketPulseSection extends StatelessWidget {
  const MarketPulseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Market Pulse',
            style: TextStyle(
              color: AppTheme.textPrimaryDark,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),

          /// Market items
          _buildMarketItem(
            name: 'NABIL Bank',
            symbol: 'NABIL',
            price: 1245.00,
            change: 1.2,
            icon: Icons.account_balance,
            iconColor: Colors.orange,
          ),
          const SizedBox(height: 8),
          _buildMarketItem(
            name: 'NIC Asia Bank',
            symbol: 'NICA',
            price: 890.50,
            change: -0.5,
            icon: Icons.business,
            iconColor: Colors.blue,
          ),
          const SizedBox(height: 8),
          _buildMarketItem(
            name: 'Nepal Reinsurance',
            symbol: 'NRIC',
            price: 1150.00,
            change: 0.8,
            icon: Icons.shield,
            iconColor: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildMarketItem({
    required String name,
    required String symbol,
    required double price,
    required double change,
    required IconData icon,
    required Color iconColor,
  }) {
    final bool isPositive = change >= 0;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          /// Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),

          const SizedBox(width: 12),

          /// Name and symbol
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppTheme.textPrimaryDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  symbol,
                  style: TextStyle(
                    color: AppTheme.textSecondaryDark,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          /// Price and change
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'रू ${price.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppTheme.textPrimaryDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${isPositive ? '+' : ''}${change.toStringAsFixed(1)}%',
                style: TextStyle(
                  color: isPositive ? AppTheme.success : AppTheme.error,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
