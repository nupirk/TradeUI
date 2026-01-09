import 'package:cloud_firestore/cloud_firestore.dart';

/// 🗄️ Firestore Database Service
/// Manages all database operations for the trading platform
class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String userId;

  DatabaseService({required this.userId});

  /// USERS COLLECTION
  /// users/{userId}
  /// Fields: name, email, portfolioValue, totalTrades, createdAt

  /// Get user data
  Future<Map<String, dynamic>?> getUserData() async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(userId)
          .get();
      return doc.data() as Map<String, dynamic>?;
    } catch (e) {
      print('Error getting user data: $e');
      return null;
    }
  }

  /// Update user data
  Future<void> updateUserData(Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(userId).update(data);
  }

  /// STRATEGIES COLLECTION
  /// strategies/{strategyId}
  /// Fields: userId, name, description, aiLogic, status, createdAt, performance

  /// Create new strategy
  Future<String> createStrategy({
    required String name,
    required String description,
    required String aiLogic,
    double stopLoss = 5.0,
    double takeProfit = 10.0,
    bool trailingStop = false,
    bool dcaEntries = false,
  }) async {
    DocumentReference doc = await _firestore.collection('strategies').add({
      'userId': userId,
      'name': name,
      'description': description,
      'aiLogic': aiLogic,
      'stopLoss': stopLoss,
      'takeProfit': takeProfit,
      'trailingStop': trailingStop,
      'dcaEntries': dcaEntries,
      'status': 'active',
      'createdAt': FieldValue.serverTimestamp(),
      'totalTrades': 0,
      'totalProfit': 0.0,
      'winRate': 0.0,
    });
    return doc.id;
  }

  /// Get user's strategies
  Stream<List<Map<String, dynamic>>> getUserStrategies() {
    return _firestore
        .collection('strategies')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => {'id': doc.id, ...doc.data()})
              .toList(),
        );
  }

  /// Update strategy status
  Future<void> updateStrategyStatus(String strategyId, String status) async {
    await _firestore.collection('strategies').doc(strategyId).update({
      'status': status,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// PORTFOLIO COLLECTION
  /// portfolio/{userId}/holdings/{holdingId}
  /// Fields: symbol, quantity, avgPrice, currentPrice, totalValue, profitLoss

  /// Add holding to portfolio
  Future<void> addHolding({
    required String symbol,
    required int quantity,
    required double avgPrice,
  }) async {
    await _firestore
        .collection('portfolio')
        .doc(userId)
        .collection('holdings')
        .doc(symbol)
        .set({
          'symbol': symbol,
          'quantity': quantity,
          'avgPrice': avgPrice,
          'addedAt': FieldValue.serverTimestamp(),
        });
  }

  /// Get user's portfolio
  Stream<List<Map<String, dynamic>>> getPortfolio() {
    return _firestore
        .collection('portfolio')
        .doc(userId)
        .collection('holdings')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => {'id': doc.id, ...doc.data()})
              .toList(),
        );
  }

  /// TRADES COLLECTION
  /// trades/{tradeId}
  /// Fields: userId, strategyId, symbol, type, quantity, entryPrice, exitPrice, profit, timestamp

  /// Record a trade
  Future<void> recordTrade({
    required String strategyId,
    required String symbol,
    required String type,
    required int quantity,
    required double entryPrice,
    double? exitPrice,
    double? profit,
  }) async {
    await _firestore.collection('trades').add({
      'userId': userId,
      'strategyId': strategyId,
      'symbol': symbol,
      'type': type,
      'quantity': quantity,
      'entryPrice': entryPrice,
      'exitPrice': exitPrice,
      'profit': profit,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// Get user's trade history
  Stream<List<Map<String, dynamic>>> getTradeHistory({int limit = 50}) {
    return _firestore
        .collection('trades')
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => {'id': doc.id, ...doc.data()})
              .toList(),
        );
  }

  /// BACKTEST RESULTS COLLECTION
  /// backtests/{backtestId}
  /// Fields: userId, strategyId, startDate, endDate, totalReturn, sharpeRatio, maxDrawdown

  /// Save backtest result
  Future<void> saveBacktestResult({
    required String strategyId,
    required DateTime startDate,
    required DateTime endDate,
    required double totalReturn,
    required double sharpeRatio,
    required double maxDrawdown,
    required int totalTrades,
    required double winRate,
  }) async {
    await _firestore.collection('backtests').add({
      'userId': userId,
      'strategyId': strategyId,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'totalReturn': totalReturn,
      'sharpeRatio': sharpeRatio,
      'maxDrawdown': maxDrawdown,
      'totalTrades': totalTrades,
      'winRate': winRate,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// WATCHLIST COLLECTION
  /// watchlist/{userId}/stocks/{symbol}
  /// Fields: symbol, addedAt

  /// Add stock to watchlist
  Future<void> addToWatchlist(String symbol) async {
    await _firestore
        .collection('watchlist')
        .doc(userId)
        .collection('stocks')
        .doc(symbol)
        .set({'symbol': symbol, 'addedAt': FieldValue.serverTimestamp()});
  }

  /// Remove from watchlist
  Future<void> removeFromWatchlist(String symbol) async {
    await _firestore
        .collection('watchlist')
        .doc(userId)
        .collection('stocks')
        .doc(symbol)
        .delete();
  }

  /// Get watchlist
  Stream<List<String>> getWatchlist() {
    return _firestore
        .collection('watchlist')
        .doc(userId)
        .collection('stocks')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toList());
  }
}
