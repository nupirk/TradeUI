/// Position model matching Laravel backend positions table
class Position {
  final int id;
  final int userId;
  final int? portfolioId;
  final int stockId;
  final int? botSessionId;
  final PositionType type;
  final int quantity;
  final double entryPrice;
  final double? currentPrice;
  final double? exitPrice;
  final PositionStatus status;
  final String? exitReason;
  final double? realizedPnl;
  final double? unrealizedPnl;

  // Risk management
  final double? stopLossPrice;
  final StopLossType? stopLossType;
  final double? stopLossPercentage;
  final double? trailingStopPeak;
  final double? takeProfitPrice;

  // Timestamps
  final DateTime entryTime;
  final DateTime? exitTime;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Related stock data
  final StockInfo? stock;

  Position({
    required this.id,
    required this.userId,
    this.portfolioId,
    required this.stockId,
    this.botSessionId,
    required this.type,
    required this.quantity,
    required this.entryPrice,
    this.currentPrice,
    this.exitPrice,
    required this.status,
    this.exitReason,
    this.realizedPnl,
    this.unrealizedPnl,
    this.stopLossPrice,
    this.stopLossType,
    this.stopLossPercentage,
    this.trailingStopPeak,
    this.takeProfitPrice,
    required this.entryTime,
    this.exitTime,
    this.createdAt,
    this.updatedAt,
    this.stock,
  });

  // Calculated properties
  double get costBasis => quantity * entryPrice;
  double get currentValue =>
      quantity * (currentPrice ?? exitPrice ?? entryPrice);
  double get pnl => currentValue - costBasis;
  double get pnlPercent => ((currentValue - costBasis) / costBasis) * 100;

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      portfolioId: json['portfolio_id'] as int?,
      stockId: json['stock_id'] as int,
      botSessionId: json['bot_session_id'] as int?,
      type: PositionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => PositionType.long,
      ),
      quantity: json['quantity'] as int,
      entryPrice: double.parse(json['entry_price'].toString()),
      currentPrice: json['current_price'] != null
          ? double.tryParse(json['current_price'].toString())
          : null,
      exitPrice: json['exit_price'] != null
          ? double.tryParse(json['exit_price'].toString())
          : null,
      status: PositionStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => PositionStatus.active,
      ),
      exitReason: json['exit_reason'] as String?,
      realizedPnl: json['realized_pnl'] != null
          ? double.tryParse(json['realized_pnl'].toString())
          : null,
      unrealizedPnl: json['unrealized_pnl'] != null
          ? double.tryParse(json['unrealized_pnl'].toString())
          : null,
      stopLossPrice: json['stop_loss_price'] != null
          ? double.tryParse(json['stop_loss_price'].toString())
          : null,
      stopLossType: json['stop_loss_type'] != null
          ? StopLossType.values.firstWhere(
              (e) => e.name == json['stop_loss_type'],
              orElse: () => StopLossType.fixed,
            )
          : null,
      stopLossPercentage: json['stop_loss_percentage'] != null
          ? double.tryParse(json['stop_loss_percentage'].toString())
          : null,
      trailingStopPeak: json['trailing_stop_peak'] != null
          ? double.tryParse(json['trailing_stop_peak'].toString())
          : null,
      takeProfitPrice: json['take_profit_price'] != null
          ? double.tryParse(json['take_profit_price'].toString())
          : null,
      entryTime: DateTime.parse(json['entry_time'] as String),
      exitTime: json['exit_time'] != null
          ? DateTime.parse(json['exit_time'] as String)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      stock: json['stock'] != null
          ? StockInfo.fromJson(json['stock'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'portfolio_id': portfolioId,
      'stock_id': stockId,
      'bot_session_id': botSessionId,
      'type': type.name,
      'quantity': quantity,
      'entry_price': entryPrice,
      'current_price': currentPrice,
      'exit_price': exitPrice,
      'status': status.name,
      'exit_reason': exitReason,
      'realized_pnl': realizedPnl,
      'unrealized_pnl': unrealizedPnl,
      'stop_loss_price': stopLossPrice,
      'stop_loss_type': stopLossType?.name,
      'stop_loss_percentage': stopLossPercentage,
      'trailing_stop_peak': trailingStopPeak,
      'take_profit_price': takeProfitPrice,
      'entry_time': entryTime.toIso8601String(),
      'exit_time': exitTime?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'stock': stock?.toJson(),
    };
  }
}

/// Position types
enum PositionType { long, short }

/// Position status
enum PositionStatus { active, closed, partially_closed }

/// Stop loss types
enum StopLossType { fixed, trailing, percentage }

/// Simplified stock info for position
class StockInfo {
  final String symbol;
  final String name;

  StockInfo({required this.symbol, required this.name});

  factory StockInfo.fromJson(Map<String, dynamic> json) {
    return StockInfo(
      symbol: json['symbol'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'symbol': symbol, 'name': name};
  }
}
