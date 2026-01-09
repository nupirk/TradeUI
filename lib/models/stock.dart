/// Stock model matching Laravel backend
class Stock {
  final int id;
  final String symbol;
  final String name;
  final String? sector;
  final bool isActive;
  final double? marketCap;
  final int? sharesOutstanding;
  final double? peRatio;
  final double? pbv;
  final double? eps;
  final double? dividendPercent;
  final double? bonusPercent;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Latest market data
  final StockMarketData? latestMarketData;

  // Pivot data for watchlist
  final StockPivotData? pivot;

  Stock({
    required this.id,
    required this.symbol,
    required this.name,
    this.sector,
    this.isActive = true,
    this.marketCap,
    this.sharesOutstanding,
    this.peRatio,
    this.pbv,
    this.eps,
    this.dividendPercent,
    this.bonusPercent,
    this.createdAt,
    this.updatedAt,
    this.latestMarketData,
    this.pivot,
  });

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      id: json['id'] as int,
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      sector: json['sector'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      marketCap: json['market_cap'] != null
          ? double.tryParse(json['market_cap'].toString())
          : null,
      sharesOutstanding: json['shares_outstanding'] as int?,
      peRatio: json['pe_ratio'] != null
          ? double.tryParse(json['pe_ratio'].toString())
          : null,
      pbv: json['pbv'] != null ? double.tryParse(json['pbv'].toString()) : null,
      eps: json['eps'] != null ? double.tryParse(json['eps'].toString()) : null,
      dividendPercent: json['dividend_percent'] != null
          ? double.tryParse(json['dividend_percent'].toString())
          : null,
      bonusPercent: json['bonus_percent'] != null
          ? double.tryParse(json['bonus_percent'].toString())
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      latestMarketData: json['latest_market_data'] != null
          ? StockMarketData.fromJson(
              json['latest_market_data'] as Map<String, dynamic>,
            )
          : null,
      pivot: json['pivot'] != null
          ? StockPivotData.fromJson(json['pivot'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'name': name,
      'sector': sector,
      'is_active': isActive,
      'market_cap': marketCap,
      'shares_outstanding': sharesOutstanding,
      'pe_ratio': peRatio,
      'pbv': pbv,
      'eps': eps,
      'dividend_percent': dividendPercent,
      'bonus_percent': bonusPercent,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'latest_market_data': latestMarketData?.toJson(),
      'pivot': pivot?.toJson(),
    };
  }
}

/// Stock market data
class StockMarketData {
  final double price;
  final double? changePercent;
  final int? volume;
  final DateTime? marketDate;

  StockMarketData({
    required this.price,
    this.changePercent,
    this.volume,
    this.marketDate,
  });

  factory StockMarketData.fromJson(Map<String, dynamic> json) {
    return StockMarketData(
      price: double.parse(json['price'].toString()),
      changePercent: json['change_percent'] != null
          ? double.tryParse(json['change_percent'].toString())
          : null,
      volume: json['volume'] as int?,
      marketDate: json['market_date'] != null
          ? DateTime.parse(json['market_date'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'price': price,
      'change_percent': changePercent,
      'volume': volume,
      'market_date': marketDate?.toIso8601String(),
    };
  }
}

/// Pivot data for watchlist stocks
class StockPivotData {
  final bool watchForBuy;
  final bool watchForSell;
  final double? targetBuyPrice;
  final double? targetSellPrice;
  final DateTime? createdAt;

  StockPivotData({
    this.watchForBuy = false,
    this.watchForSell = false,
    this.targetBuyPrice,
    this.targetSellPrice,
    this.createdAt,
  });

  factory StockPivotData.fromJson(Map<String, dynamic> json) {
    return StockPivotData(
      watchForBuy: json['watch_for_buy'] as bool? ?? false,
      watchForSell: json['watch_for_sell'] as bool? ?? false,
      targetBuyPrice: json['target_buy_price'] != null
          ? double.tryParse(json['target_buy_price'].toString())
          : null,
      targetSellPrice: json['target_sell_price'] != null
          ? double.tryParse(json['target_sell_price'].toString())
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'watch_for_buy': watchForBuy,
      'watch_for_sell': watchForSell,
      'target_buy_price': targetBuyPrice,
      'target_sell_price': targetSellPrice,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
