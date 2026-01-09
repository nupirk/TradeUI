/// Dashboard statistics model
class DashboardStats {
  final double portfolioValue;
  final String dailyChange;
  final String dailyChangePercent;
  final double totalInvested;
  final int activeSessions;
  final int totalSessions;
  final int totalOrders;
  final int executedOrders;
  final int pendingOrders;
  final int failedOrders;
  final int watchlistCount;

  DashboardStats({
    required this.portfolioValue,
    required this.dailyChange,
    required this.dailyChangePercent,
    required this.totalInvested,
    required this.activeSessions,
    required this.totalSessions,
    required this.totalOrders,
    required this.executedOrders,
    required this.pendingOrders,
    required this.failedOrders,
    required this.watchlistCount,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      portfolioValue: double.parse(json['portfolio_value'].toString()),
      dailyChange: json['daily_change'] as String,
      dailyChangePercent: json['daily_change_percent'] as String,
      totalInvested: double.parse(json['total_invested'].toString()),
      activeSessions: json['active_sessions'] as int,
      totalSessions: json['total_sessions'] as int,
      totalOrders: json['total_orders'] as int,
      executedOrders: json['executed_orders'] as int,
      pendingOrders: json['pending_orders'] as int,
      failedOrders: json['failed_orders'] as int,
      watchlistCount: json['watchlist_count'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'portfolio_value': portfolioValue,
      'daily_change': dailyChange,
      'daily_change_percent': dailyChangePercent,
      'total_invested': totalInvested,
      'active_sessions': activeSessions,
      'total_sessions': totalSessions,
      'total_orders': totalOrders,
      'executed_orders': executedOrders,
      'pending_orders': pendingOrders,
      'failed_orders': failedOrders,
      'watchlist_count': watchlistCount,
    };
  }
}

/// Usage metric for dashboard
class UsageMetric {
  final String label;
  final String value;
  final double change;
  final String trend; // 'up', 'down', 'neutral'
  final String icon;

  UsageMetric({
    required this.label,
    required this.value,
    required this.change,
    required this.trend,
    required this.icon,
  });

  factory UsageMetric.fromJson(Map<String, dynamic> json) {
    return UsageMetric(
      label: json['label'] as String,
      value: json['value'] as String,
      change: double.parse(json['change'].toString()),
      trend: json['trend'] as String,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'value': value,
      'change': change,
      'trend': trend,
      'icon': icon,
    };
  }
}

/// Recent activity item
class RecentActivity {
  final int id;
  final String type;
  final String description;
  final DateTime timestamp;
  final String? amount;
  final String icon;

  RecentActivity({
    required this.id,
    required this.type,
    required this.description,
    required this.timestamp,
    this.amount,
    required this.icon,
  });

  factory RecentActivity.fromJson(Map<String, dynamic> json) {
    return RecentActivity(
      id: json['id'] as int,
      type: json['type'] as String,
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      amount: json['amount'] as String?,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'amount': amount,
      'icon': icon,
    };
  }
}

/// Favorite instrument
class FavoriteInstrument {
  final String symbol;
  final String name;
  final String price;
  final String change;
  final String trend; // 'up' or 'down'

  FavoriteInstrument({
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
    required this.trend,
  });

  factory FavoriteInstrument.fromJson(Map<String, dynamic> json) {
    return FavoriteInstrument(
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      price: json['price'] as String,
      change: json['change'] as String,
      trend: json['trend'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'name': name,
      'price': price,
      'change': change,
      'trend': trend,
    };
  }
}
