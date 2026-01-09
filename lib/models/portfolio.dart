import 'position.dart';
import 'stock.dart';

/// Portfolio model matching Laravel backend
class Portfolio {
  final int id;
  final int userId;
  final String name;
  final String? description;
  final bool isDefault;
  final double totalValue;
  final double totalPnl;
  final double performancePercentage;
  final int stocksCount;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Relations
  final List<Stock>? stocks;
  final List<PortfolioHolding>? holdings;
  final List<Position>? activePositions;

  Portfolio({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    this.isDefault = false,
    required this.totalValue,
    required this.totalPnl,
    required this.performancePercentage,
    this.stocksCount = 0,
    this.createdAt,
    this.updatedAt,
    this.stocks,
    this.holdings,
    this.activePositions,
  });

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    return Portfolio(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      isDefault: json['is_default'] as bool? ?? false,
      totalValue: double.parse(json['total_value'].toString()),
      totalPnl: double.parse(json['total_pnl'].toString()),
      performancePercentage: double.parse(
        json['performance_percentage'].toString(),
      ),
      stocksCount: json['stocks_count'] as int? ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      stocks: json['stocks'] != null
          ? (json['stocks'] as List)
                .map((e) => Stock.fromJson(e as Map<String, dynamic>))
                .toList()
          : null,
      holdings: json['holdings'] != null
          ? (json['holdings'] as List)
                .map(
                  (e) => PortfolioHolding.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : null,
      activePositions: json['active_positions'] != null
          ? (json['active_positions'] as List)
                .map((e) => Position.fromJson(e as Map<String, dynamic>))
                .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'description': description,
      'is_default': isDefault,
      'total_value': totalValue,
      'total_pnl': totalPnl,
      'performance_percentage': performancePercentage,
      'stocks_count': stocksCount,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'stocks': stocks?.map((e) => e.toJson()).toList(),
      'holdings': holdings?.map((e) => e.toJson()).toList(),
      'active_positions': activePositions?.map((e) => e.toJson()).toList(),
    };
  }
}

/// Portfolio holding from portfolio_holdings table
class PortfolioHolding {
  final int id;
  final int portfolioId;
  final int stockId;
  final int quantity;
  final double avgPrice;
  final double currentPrice;
  final double totalValue;
  final double unrealizedPnl;
  final double unrealizedPnlPercent;
  final DateTime? updatedAt;

  // Stock info
  final StockInfo? stock;

  PortfolioHolding({
    required this.id,
    required this.portfolioId,
    required this.stockId,
    required this.quantity,
    required this.avgPrice,
    required this.currentPrice,
    required this.totalValue,
    required this.unrealizedPnl,
    required this.unrealizedPnlPercent,
    this.updatedAt,
    this.stock,
  });

  factory PortfolioHolding.fromJson(Map<String, dynamic> json) {
    return PortfolioHolding(
      id: json['id'] as int,
      portfolioId: json['portfolio_id'] as int,
      stockId: json['stock_id'] as int,
      quantity: json['quantity'] as int,
      avgPrice: double.parse(json['avg_price'].toString()),
      currentPrice: double.parse(json['current_price'].toString()),
      totalValue: double.parse(json['total_value'].toString()),
      unrealizedPnl: double.parse(json['unrealized_pnl'].toString()),
      unrealizedPnlPercent: double.parse(
        json['unrealized_pnl_percent'].toString(),
      ),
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
      'portfolio_id': portfolioId,
      'stock_id': stockId,
      'quantity': quantity,
      'avg_price': avgPrice,
      'current_price': currentPrice,
      'total_value': totalValue,
      'unrealized_pnl': unrealizedPnl,
      'unrealized_pnl_percent': unrealizedPnlPercent,
      'updated_at': updatedAt?.toIso8601String(),
      'stock': stock?.toJson(),
    };
  }
}

/// Portfolio summary statistics
class PortfolioSummary {
  final double totalValue;
  final double totalCost;
  final double totalPl;
  final double totalPlPercent;
  final int positionsCount;
  final double todaysChange;
  final double todaysChangePercent;
  final PerformerInfo? bestPerformer;
  final PerformerInfo? worstPerformer;

  PortfolioSummary({
    required this.totalValue,
    required this.totalCost,
    required this.totalPl,
    required this.totalPlPercent,
    required this.positionsCount,
    required this.todaysChange,
    required this.todaysChangePercent,
    this.bestPerformer,
    this.worstPerformer,
  });

  factory PortfolioSummary.fromJson(Map<String, dynamic> json) {
    return PortfolioSummary(
      totalValue: double.parse(json['total_value'].toString()),
      totalCost: double.parse(json['total_cost'].toString()),
      totalPl: double.parse(json['total_pl'].toString()),
      totalPlPercent: double.parse(json['total_pl_percent'].toString()),
      positionsCount: json['positions_count'] as int,
      todaysChange: double.parse(json['todays_change'].toString()),
      todaysChangePercent: double.parse(
        json['todays_change_percent'].toString(),
      ),
      bestPerformer: json['best_performer'] != null
          ? PerformerInfo.fromJson(
              json['best_performer'] as Map<String, dynamic>,
            )
          : null,
      worstPerformer: json['worst_performer'] != null
          ? PerformerInfo.fromJson(
              json['worst_performer'] as Map<String, dynamic>,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_value': totalValue,
      'total_cost': totalCost,
      'total_pl': totalPl,
      'total_pl_percent': totalPlPercent,
      'positions_count': positionsCount,
      'todays_change': todaysChange,
      'todays_change_percent': todaysChangePercent,
      'best_performer': bestPerformer?.toJson(),
      'worst_performer': worstPerformer?.toJson(),
    };
  }
}

/// Best/worst performer info
class PerformerInfo {
  final String symbol;
  final double plPercent;
  final double pl;

  PerformerInfo({
    required this.symbol,
    required this.plPercent,
    required this.pl,
  });

  factory PerformerInfo.fromJson(Map<String, dynamic> json) {
    return PerformerInfo(
      symbol: json['symbol'] as String,
      plPercent: double.parse(json['pl_percent'].toString()),
      pl: double.parse(json['pl'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {'symbol': symbol, 'pl_percent': plPercent, 'pl': pl};
  }
}

/// Sector breakdown for pie chart
class SectorBreakdown {
  final String sector;
  final double value;
  final double percentage;
  final int count;
  final List<String> stocks;

  SectorBreakdown({
    required this.sector,
    required this.value,
    required this.percentage,
    required this.count,
    required this.stocks,
  });

  factory SectorBreakdown.fromJson(Map<String, dynamic> json) {
    return SectorBreakdown(
      sector: json['sector'] as String,
      value: double.parse(json['value'].toString()),
      percentage: double.parse(json['percentage'].toString()),
      count: json['count'] as int,
      stocks: (json['stocks'] as List).map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sector': sector,
      'value': value,
      'percentage': percentage,
      'count': count,
      'stocks': stocks,
    };
  }
}

/// Stock info for position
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
