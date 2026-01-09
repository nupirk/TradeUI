/// Bot session model matching Laravel backend
class BotSession {
  final int id;
  final int userId;
  final String sessionId;
  final String status;
  final bool isLoggedIn;
  final String? tmsUsername;
  final String? currentSymbol;
  final DateTime? startedAt;
  final DateTime? lastActivity;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  BotSession({
    required this.id,
    required this.userId,
    required this.sessionId,
    required this.status,
    this.isLoggedIn = false,
    this.tmsUsername,
    this.currentSymbol,
    this.startedAt,
    this.lastActivity,
    this.createdAt,
    this.updatedAt,
  });

  factory BotSession.fromJson(Map<String, dynamic> json) {
    return BotSession(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      sessionId: json['session_id'] as String,
      status: json['status'] as String,
      isLoggedIn: json['is_logged_in'] as bool? ?? false,
      tmsUsername: json['tms_username'] as String?,
      currentSymbol: json['current_symbol'] as String?,
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'] as String)
          : null,
      lastActivity: json['last_activity'] != null
          ? DateTime.parse(json['last_activity'] as String)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'session_id': sessionId,
      'status': status,
      'is_logged_in': isLoggedIn,
      'tms_username': tmsUsername,
      'current_symbol': currentSymbol,
      'started_at': startedAt?.toIso8601String(),
      'last_activity': lastActivity?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

/// Trade order model matching Laravel backend
class TradeOrder {
  final int id;
  final int userId;
  final int? botSessionId;
  final String symbol;
  final String action; // buy or sell
  final int quantity;
  final double? price;
  final String orderType; // market or limit
  final String status;
  final String? errorMessage;
  final DateTime createdAt;
  final DateTime? updatedAt;

  TradeOrder({
    required this.id,
    required this.userId,
    this.botSessionId,
    required this.symbol,
    required this.action,
    required this.quantity,
    this.price,
    required this.orderType,
    required this.status,
    this.errorMessage,
    required this.createdAt,
    this.updatedAt,
  });

  factory TradeOrder.fromJson(Map<String, dynamic> json) {
    return TradeOrder(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      botSessionId: json['bot_session_id'] as int?,
      symbol: json['symbol'] as String,
      action: json['action'] as String,
      quantity: json['quantity'] as int,
      price: json['price'] != null
          ? double.tryParse(json['price'].toString())
          : null,
      orderType: json['order_type'] as String,
      status: json['status'] as String,
      errorMessage: json['error_message'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'bot_session_id': botSessionId,
      'symbol': symbol,
      'action': action,
      'quantity': quantity,
      'price': price,
      'order_type': orderType,
      'status': status,
      'error_message': errorMessage,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

/// TMS Account (stored in shared preferences, not backend)
class TMSAccount {
  final String id;
  final String accountName;
  final String tmsUsername;
  final String tmsPassword;

  TMSAccount({
    required this.id,
    required this.accountName,
    required this.tmsUsername,
    required this.tmsPassword,
  });

  factory TMSAccount.fromJson(Map<String, dynamic> json) {
    return TMSAccount(
      id: json['id'] as String,
      accountName: json['account_name'] as String,
      tmsUsername: json['tms_username'] as String,
      tmsPassword: json['tms_password'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'account_name': accountName,
      'tms_username': tmsUsername,
      'tms_password': tmsPassword,
    };
  }
}

/// Trade request model
class TradeRequest {
  final int? botSessionId;
  final String symbol;
  final String action;
  final int quantity;
  final double? price;
  final String orderType;
  final double? stopLossPrice;
  final String? stopLossType;
  final String? stopLossAction;
  final double? takeProfitPrice;
  final String? takeProfitAction;

  TradeRequest({
    this.botSessionId,
    required this.symbol,
    required this.action,
    required this.quantity,
    this.price,
    this.orderType = 'market',
    this.stopLossPrice,
    this.stopLossType,
    this.stopLossAction,
    this.takeProfitPrice,
    this.takeProfitAction,
  });

  Map<String, dynamic> toJson() {
    return {
      'bot_session_id': botSessionId,
      'symbol': symbol,
      'action': action,
      'quantity': quantity,
      'price': price,
      'order_type': orderType,
      'stop_loss_price': stopLossPrice,
      'stop_loss_type': stopLossType,
      'stop_loss_action': stopLossAction,
      'take_profit_price': takeProfitPrice,
      'take_profit_action': takeProfitAction,
    };
  }
}

/// Service status
class ServiceStatus {
  final bool serviceRunning;
  final String status;

  ServiceStatus({required this.serviceRunning, required this.status});

  factory ServiceStatus.fromJson(Map<String, dynamic> json) {
    return ServiceStatus(
      serviceRunning: json['service_running'] as bool,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'service_running': serviceRunning, 'status': status};
  }
}
