import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ManualTradeScreen extends StatefulWidget {
  const ManualTradeScreen({super.key});

  @override
  State<ManualTradeScreen> createState() => _ManualTradeScreenState();
}

class _ManualTradeScreenState extends State<ManualTradeScreen> {
  final TextEditingController _symbolController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  bool _isBuy = true; // true for Buy, false for Sell
  String _orderType = 'Limit'; // Limit or Market
  double _swipeProgress = 0.0; // For swipe-to-confirm

  @override
  void initState() {
    super.initState();
    // Pre-fill with example data
    _symbolController.text = 'NABIL';
    _quantityController.text = '100';
    _priceController.text = '1250';
  }

  @override
  void dispose() {
    _symbolController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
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
          'Manual Trade',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              // TODO: Show order history
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Buy/Sell toggle
            _buildBuySellToggle(),

            const SizedBox(height: 24),

            // Stock symbol input
            _buildInputField(
              controller: _symbolController,
              label: 'Stock Symbol',
              hint: 'e.g., NABIL',
              icon: Icons.search,
            ),

            const SizedBox(height: 16),

            // Order type selector
            _buildOrderTypeSelector(),

            const SizedBox(height: 16),

            // Quantity input
            _buildInputField(
              controller: _quantityController,
              label: 'Quantity',
              hint: 'Enter quantity',
              icon: Icons.numbers,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 16),

            // Price input (only for limit orders)
            if (_orderType == 'Limit')
              _buildInputField(
                controller: _priceController,
                label: 'Price per Share',
                hint: 'Enter price',
                icon: Icons.currency_rupee,
                keyboardType: TextInputType.number,
              ),

            const SizedBox(height: 24),

            // Order preview card
            _buildOrderPreview(),

            const SizedBox(height: 24),

            // Swipe to confirm
            _buildSwipeToConfirm(),

            const SizedBox(height: 16),

            // Risk disclaimer
            _buildRiskDisclaimer(),
          ],
        ),
      ),
    );
  }

  /// Buy/Sell toggle buttons
  Widget _buildBuySellToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  _isBuy = true;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: _isBuy ? AppTheme.success : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'BUY',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  _isBuy = false;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: !_isBuy ? AppTheme.error : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'SELL',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Order type selector (Limit/Market)
  Widget _buildOrderTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Order Type',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _orderType = 'Limit';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: _orderType == 'Limit'
                        ? AppTheme.primary.withOpacity(0.2)
                        : AppTheme.surfaceDark,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _orderType == 'Limit'
                          ? AppTheme.primary
                          : Colors.white24,
                    ),
                  ),
                  child: Text(
                    'Limit',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _orderType == 'Limit'
                          ? AppTheme.primary
                          : Colors.white70,
                      fontSize: 15,
                      fontWeight: _orderType == 'Limit'
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InkWell(
                onTap: () {
                  setState(() {
                    _orderType = 'Market';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: _orderType == 'Market'
                        ? AppTheme.primary.withOpacity(0.2)
                        : AppTheme.surfaceDark,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: _orderType == 'Market'
                          ? AppTheme.primary
                          : Colors.white24,
                    ),
                  ),
                  child: Text(
                    'Market',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _orderType == 'Market'
                          ? AppTheme.primary
                          : Colors.white70,
                      fontSize: 15,
                      fontWeight: _orderType == 'Market'
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Input field builder
  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.white38),
            prefixIcon: Icon(icon, color: Colors.white54),
            filled: true,
            fillColor: AppTheme.surfaceDark,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ],
    );
  }

  /// Order preview with calculations
  Widget _buildOrderPreview() {
    // Calculate totals
    final quantity = int.tryParse(_quantityController.text) ?? 0;
    final price = double.tryParse(_priceController.text) ?? 0;
    final subtotal = quantity * price;
    final commission = subtotal * 0.004; // 0.4% commission
    final sebon = subtotal * 0.00015; // 0.015% SEBON fee
    final total = subtotal + commission + sebon;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _isBuy
              ? AppTheme.success.withOpacity(0.3)
              : AppTheme.error.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _isBuy ? Icons.trending_up : Icons.trending_down,
                color: _isBuy ? AppTheme.success : AppTheme.error,
              ),
              const SizedBox(width: 8),
              Text(
                'Order Preview',
                style: TextStyle(
                  color: _isBuy ? AppTheme.success : AppTheme.error,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _buildPreviewRow('Subtotal', 'रू ${subtotal.toStringAsFixed(2)}'),
          _buildPreviewRow(
            'Commission (0.4%)',
            'रू ${commission.toStringAsFixed(2)}',
          ),
          _buildPreviewRow('SEBON (0.015%)', 'रू ${sebon.toStringAsFixed(2)}'),

          const Divider(height: 24, color: Colors.white24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'रू ${total.toStringAsFixed(2)}',
                style: TextStyle(
                  color: _isBuy ? AppTheme.success : AppTheme.error,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Preview row helper
  Widget _buildPreviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white54, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  /// Swipe to confirm button
  Widget _buildSwipeToConfirm() {
    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        setState(() {
          _swipeProgress = (_swipeProgress + details.delta.dx / 250).clamp(
            0.0,
            1.0,
          );
        });
      },
      onHorizontalDragEnd: (details) {
        if (_swipeProgress >= 0.9) {
          // Execute trade
          _executeTrade();
        } else {
          setState(() {
            _swipeProgress = 0.0;
          });
        }
      },
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: AppTheme.surfaceDark,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: _isBuy ? AppTheme.success : AppTheme.error,
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            // Progress background
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: MediaQuery.of(context).size.width * _swipeProgress,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isBuy
                      ? [
                          AppTheme.success.withOpacity(0.3),
                          AppTheme.success.withOpacity(0.1),
                        ]
                      : [
                          AppTheme.error.withOpacity(0.3),
                          AppTheme.error.withOpacity(0.1),
                        ],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
            ),

            // Text
            Center(
              child: Text(
                'Swipe to ${_isBuy ? 'Buy' : 'Sell'} →',
                style: TextStyle(
                  color: _isBuy ? AppTheme.success : AppTheme.error,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Slider thumb
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              left: (MediaQuery.of(context).size.width - 92) * _swipeProgress,
              child: Container(
                width: 56,
                height: 56,
                margin: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: _isBuy ? AppTheme.success : AppTheme.error,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Risk disclaimer widget
  Widget _buildRiskDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.warning.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.warning.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: AppTheme.warning, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Trading involves risk. Please review your order carefully before confirming.',
              style: TextStyle(color: AppTheme.warning, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  /// Execute trade (show success dialog)
  void _executeTrade() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: AppTheme.success, size: 28),
            const SizedBox(width: 12),
            const Text('Order Placed', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Text(
          'Your ${_isBuy ? 'buy' : 'sell'} order for ${_quantityController.text} shares of ${_symbolController.text} has been placed successfully.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _swipeProgress = 0.0;
              });
            },
            child: Text(
              'View Orders',
              style: TextStyle(color: AppTheme.primary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Go back to dashboard
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}
