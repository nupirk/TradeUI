/// Backtest strategy model
class Strategy {
  final String id;
  final String name;
  final String description;
  final List<StrategyParameter> parameters;

  Strategy({
    required this.id,
    required this.name,
    required this.description,
    required this.parameters,
  });

  factory Strategy.fromJson(Map<String, dynamic> json) {
    return Strategy(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      parameters: (json['parameters'] as List)
          .map((e) => StrategyParameter.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'parameters': parameters.map((e) => e.toJson()).toList(),
    };
  }
}

/// Strategy parameter
class StrategyParameter {
  final String name;
  final String label;
  final String? description;
  final String type;
  final double defaultValue;
  final double? min;
  final double? max;

  StrategyParameter({
    required this.name,
    required this.label,
    this.description,
    required this.type,
    required this.defaultValue,
    this.min,
    this.max,
  });

  factory StrategyParameter.fromJson(Map<String, dynamic> json) {
    return StrategyParameter(
      name: json['name'] as String,
      label: json['label'] as String,
      description: json['description'] as String?,
      type: json['type'] as String,
      defaultValue: double.parse(json['default'].toString()),
      min: json['min'] != null ? double.tryParse(json['min'].toString()) : null,
      max: json['max'] != null ? double.tryParse(json['max'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'label': label,
      'description': description,
      'type': type,
      'default': defaultValue,
      'min': min,
      'max': max,
    };
  }
}

/// Backtest result model matching Python backtesting_engine.py
class BacktestResult {
  final String strategyName;
  final DateTime startDate;
  final DateTime endDate;
  final double initialCapital;
  final double finalCapital;
  final double totalReturn;
  final double totalReturnPercent;
  final int totalTrades;
  final int winningTrades;
  final int losingTrades;
  final double winRate;
  final double maxDrawdown;
  final double maxDrawdownPercent;
  final double sharpeRatio;
  final double realizedPnl;
  final double unrealizedPnl;
  final double totalCommissions;
  final double avgWin;
  final double avgLoss;
  final double profitFactor;
  final double grossProfit;
  final double grossLoss;

  // Data for charts
  final List<Trade> trades;
  final List<EquityCurvePoint> equityCurve;
  final List<Position> positions;

  BacktestResult({
    required this.strategyName,
    required this.startDate,
    required this.endDate,
    required this.initialCapital,
    required this.finalCapital,
    required this.totalReturn,
    required this.totalReturnPercent,
    required this.totalTrades,
    required this.winningTrades,
    required this.losingTrades,
    required this.winRate,
    required this.maxDrawdown,
    required this.maxDrawdownPercent,
    required this.sharpeRatio,
    required this.realizedPnl,
    required this.unrealizedPnl,
    required this.totalCommissions,
    required this.avgWin,
    required this.avgLoss,
    required this.profitFactor,
    required this.grossProfit,
    required this.grossLoss,
    required this.trades,
    required this.equityCurve,
    required this.positions,
  });

  factory BacktestResult.fromJson(Map<String, dynamic> json) {
    return BacktestResult(
      strategyName: json['strategy_name'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      initialCapital: double.parse(json['initial_capital'].toString()),
      finalCapital: double.parse(json['final_capital'].toString()),
      totalReturn: double.parse(json['total_return'].toString()),
      totalReturnPercent: double.parse(json['total_return_percent'].toString()),
      totalTrades: json['total_trades'] as int,
      winningTrades: json['winning_trades'] as int,
      losingTrades: json['losing_trades'] as int,
      winRate: double.parse(json['win_rate'].toString()),
      maxDrawdown: double.parse(json['max_drawdown'].toString()),
      maxDrawdownPercent: double.parse(json['max_drawdown_percent'].toString()),
      sharpeRatio: double.parse(json['sharpe_ratio'].toString()),
      realizedPnl: double.parse(json['realized_pnl'].toString()),
      unrealizedPnl: double.parse(json['unrealized_pnl'].toString()),
      totalCommissions: double.parse(json['total_commissions'].toString()),
      avgWin: double.parse(json['avg_win'].toString()),
      avgLoss: double.parse(json['avg_loss'].toString()),
      profitFactor: double.parse(json['profit_factor'].toString()),
      grossProfit: double.parse(json['gross_profit'].toString()),
      grossLoss: double.parse(json['gross_loss'].toString()),
      trades: (json['trades'] as List)
          .map((e) => Trade.fromJson(e as Map<String, dynamic>))
          .toList(),
      equityCurve: (json['equity_curve'] as List)
          .map((e) => EquityCurvePoint.fromJson(e as Map<String, dynamic>))
          .toList(),
      positions: (json['positions'] as List)
          .map((e) => Position.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strategy_name': strategyName,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'initial_capital': initialCapital,
      'final_capital': finalCapital,
      'total_return': totalReturn,
      'total_return_percent': totalReturnPercent,
      'total_trades': totalTrades,
      'winning_trades': winningTrades,
      'losing_trades': losingTrades,
      'win_rate': winRate,
      'max_drawdown': maxDrawdown,
      'max_drawdown_percent': maxDrawdownPercent,
      'sharpe_ratio': sharpeRatio,
      'realized_pnl': realizedPnl,
      'unrealized_pnl': unrealizedPnl,
      'total_commissions': totalCommissions,
      'avg_win': avgWin,
      'avg_loss': avgLoss,
      'profit_factor': profitFactor,
      'gross_profit': grossProfit,
      'gross_loss': grossLoss,
      'trades': trades.map((e) => e.toJson()).toList(),
      'equity_curve': equityCurve.map((e) => e.toJson()).toList(),
      'positions': positions.map((e) => e.toJson()).toList(),
    };
  }
}

/// Trade from backtest
class Trade {
  final String symbol;
  final String action;
  final int quantity;
  final double price;
  final DateTime timestamp;
  final double? commission;
  final double? pnl;

  Trade({
    required this.symbol,
    required this.action,
    required this.quantity,
    required this.price,
    required this.timestamp,
    this.commission,
    this.pnl,
  });

  factory Trade.fromJson(Map<String, dynamic> json) {
    return Trade(
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      quantity: json['quantity'] as int,
      price: double.parse(json['price'].toString()),
      timestamp: DateTime.parse(json['timestamp'] as String),
      commission: json['commission'] != null
          ? double.tryParse(json['commission'].toString())
          : null,
      pnl: json['pnl'] != null ? double.tryParse(json['pnl'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'action': action,
      'quantity': quantity,
      'price': price,
      'timestamp': timestamp.toIso8601String(),
      'commission': commission,
      'pnl': pnl,
    };
  }
}

/// Equity curve point for chart
class EquityCurvePoint {
  final DateTime date;
  final double value;

  EquityCurvePoint({required this.date, required this.value});

  factory EquityCurvePoint.fromJson(Map<String, dynamic> json) {
    return EquityCurvePoint(
      date: DateTime.parse(json['date'] as String),
      value: double.parse(json['value'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {'date': date.toIso8601String(), 'value': value};
  }
}

/// Position from backtest
class Position {
  final String symbol;
  final int quantity;
  final double avgPrice;
  final double currentPrice;

  Position({
    required this.symbol,
    required this.quantity,
    required this.avgPrice,
    required this.currentPrice,
  });

  double get value => quantity * currentPrice;
  double get costBasis => quantity * avgPrice;
  double get pnl => value - costBasis;
  double get pnlPercent => ((value - costBasis) / costBasis) * 100;

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      symbol: json['symbol'] as String,
      quantity: json['quantity'] as int,
      avgPrice: double.parse(json['avg_price'].toString()),
      currentPrice: double.parse(json['current_price'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'quantity': quantity,
      'avg_price': avgPrice,
      'current_price': currentPrice,
    };
  }
}

/// Backtest request model
class BacktestRequest {
  final String strategyId;
  final String symbol;
  final DateTime startDate;
  final DateTime endDate;
  final double initialCapital;
  final Map<String, double> parameters;

  BacktestRequest({
    required this.strategyId,
    required this.symbol,
    required this.startDate,
    required this.endDate,
    required this.initialCapital,
    required this.parameters,
  });

  Map<String, dynamic> toJson() {
    return {
      'strategy_id': strategyId,
      'symbol': symbol,
      'start_date': startDate.toIso8601String().split('T')[0],
      'end_date': endDate.toIso8601String().split('T')[0],
      'initial_capital': initialCapital,
      'parameters': parameters,
    };
  }
}
