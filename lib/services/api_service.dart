import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/stock.dart';
import '../models/position.dart';
import '../models/portfolio.dart';
import '../models/backtest.dart';
import '../models/trading.dart';
import '../models/dashboard.dart';

/// API Service for Laravel backend integration
class ApiService {
  // Base URL - Update this to your Laravel backend URL
  static const String baseUrl = 'http://localhost:8000/api';

  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Auth token
  String? _token;

  /// Set authentication token
  Future<void> setToken(String token) async {
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('api_token', token);
  }

  /// Get stored token
  Future<String?> getToken() async {
    if (_token != null) return _token;
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('api_token');
    return _token;
  }

  /// Clear token (logout)
  Future<void> clearToken() async {
    _token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('api_token');
  }

  /// Get headers with authentication
  Future<Map<String, String>> _getHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Handle API errors
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return json.decode(response.body);
    } else {
      final error = json.decode(response.body);
      throw ApiException(
        error['message'] ?? 'An error occurred',
        response.statusCode,
      );
    }
  }

  // =========================
  // Dashboard APIs
  // =========================

  /// Get dashboard statistics
  Future<DashboardStats> getDashboardStats() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/dashboard/stats'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return DashboardStats.fromJson(data);
  }

  // =========================
  // Portfolio APIs
  // =========================

  /// Get all portfolios
  Future<List<Portfolio>> getPortfolios() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/portfolios'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => Portfolio.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Get portfolio by ID
  Future<Portfolio> getPortfolio(int id) async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/portfolios/$id'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return Portfolio.fromJson(data);
  }

  /// Create portfolio
  Future<Portfolio> createPortfolio(Map<String, dynamic> portfolioData) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/portfolios'),
      headers: headers,
      body: json.encode(portfolioData),
    );
    final data = _handleResponse(response);
    return Portfolio.fromJson(data);
  }

  /// Update portfolio
  Future<Portfolio> updatePortfolio(
    int id,
    Map<String, dynamic> portfolioData,
  ) async {
    final headers = await _getHeaders();
    final response = await http.put(
      Uri.parse('$baseUrl/portfolios/$id'),
      headers: headers,
      body: json.encode(portfolioData),
    );
    final data = _handleResponse(response);
    return Portfolio.fromJson(data);
  }

  /// Delete portfolio
  Future<void> deletePortfolio(int id) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$baseUrl/portfolios/$id'),
      headers: headers,
    );
    _handleResponse(response);
  }

  /// Get portfolio summary
  Future<PortfolioSummary> getPortfolioSummary(int portfolioId) async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/portfolios/$portfolioId/summary'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return PortfolioSummary.fromJson(data);
  }

  /// Get sector breakdown
  Future<List<SectorBreakdown>> getSectorBreakdown(int portfolioId) async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/portfolios/$portfolioId/sector-breakdown'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => SectorBreakdown.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // =========================
  // Position APIs
  // =========================

  /// Get all positions
  Future<List<Position>> getPositions({int? portfolioId}) async {
    final headers = await _getHeaders();
    final uri = portfolioId != null
        ? Uri.parse('$baseUrl/positions?portfolio_id=$portfolioId')
        : Uri.parse('$baseUrl/positions');
    final response = await http.get(uri, headers: headers);
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => Position.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Create position
  Future<Position> createPosition(Map<String, dynamic> positionData) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/positions'),
      headers: headers,
      body: json.encode(positionData),
    );
    final data = _handleResponse(response);
    return Position.fromJson(data);
  }

  /// Update position
  Future<Position> updatePosition(
    int id,
    Map<String, dynamic> positionData,
  ) async {
    final headers = await _getHeaders();
    final response = await http.put(
      Uri.parse('$baseUrl/positions/$id'),
      headers: headers,
      body: json.encode(positionData),
    );
    final data = _handleResponse(response);
    return Position.fromJson(data);
  }

  /// Close position
  Future<Position> closePosition(int id, double exitPrice) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/positions/$id/close'),
      headers: headers,
      body: json.encode({'exit_price': exitPrice}),
    );
    final data = _handleResponse(response);
    return Position.fromJson(data);
  }

  // =========================
  // Stock APIs
  // =========================

  /// Get all stocks
  Future<List<Stock>> getStocks({int? page, int? perPage}) async {
    final headers = await _getHeaders();
    var url = '$baseUrl/stocks';
    if (page != null || perPage != null) {
      url += '?page=${page ?? 1}&per_page=${perPage ?? 50}';
    }
    final response = await http.get(Uri.parse(url), headers: headers);
    final data = _handleResponse(response);
    return (data['data'] as List)
        .map((e) => Stock.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Search stocks
  Future<List<Stock>> searchStocks(String query) async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/stocks/search?q=$query'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => Stock.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Get stock by symbol
  Future<Stock> getStock(String symbol) async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/stocks/$symbol'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return Stock.fromJson(data);
  }

  // =========================
  // Trading APIs
  // =========================

  /// Execute trade
  Future<TradeOrder> executeTrade(TradeRequest tradeRequest) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/trades'),
      headers: headers,
      body: json.encode(tradeRequest.toJson()),
    );
    final data = _handleResponse(response);
    return TradeOrder.fromJson(data);
  }

  /// Get trade orders
  Future<List<TradeOrder>> getTradeOrders({int? page}) async {
    final headers = await _getHeaders();
    var url = '$baseUrl/trades';
    if (page != null) {
      url += '?page=$page';
    }
    final response = await http.get(Uri.parse(url), headers: headers);
    final data = _handleResponse(response);
    return (data['data'] as List)
        .map((e) => TradeOrder.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // =========================
  // Backtesting APIs
  // =========================

  /// Get available strategies
  Future<List<Strategy>> getStrategies() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/backtest/strategies'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => Strategy.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Run backtest
  Future<BacktestResult> runBacktest(BacktestRequest request) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/backtest/run'),
      headers: headers,
      body: json.encode(request.toJson()),
    );
    final data = _handleResponse(response);
    return BacktestResult.fromJson(data);
  }

  /// Get backtest results
  Future<List<BacktestResult>> getBacktestResults() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/backtest/results'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => BacktestResult.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // =========================
  // Bot Management APIs
  // =========================

  /// Get bot sessions
  Future<List<BotSession>> getBotSessions() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/bot/sessions'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data['sessions'] as List)
        .map((e) => BotSession.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Create bot session
  Future<BotSession> createBotSession(String tmsUsername) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/bot/sessions'),
      headers: headers,
      body: json.encode({'tms_username': tmsUsername}),
    );
    final data = _handleResponse(response);
    return BotSession.fromJson(data);
  }

  /// Delete bot session
  Future<void> deleteBotSession(int sessionId) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$baseUrl/bot/sessions/$sessionId'),
      headers: headers,
    );
    _handleResponse(response);
  }

  /// Control bot (start/stop)
  Future<void> controlBot(int sessionId, String action) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/bot/control'),
      headers: headers,
      body: json.encode({'session_id': sessionId, 'action': action}),
    );
    _handleResponse(response);
  }

  /// Get service status
  Future<ServiceStatus> getServiceStatus() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/bot/status'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return ServiceStatus.fromJson(data);
  }

  // =========================
  // Watchlist APIs
  // =========================

  /// Get watchlist
  Future<List<Stock>> getWatchlist() async {
    final headers = await _getHeaders();
    final response = await http.get(
      Uri.parse('$baseUrl/watchlist'),
      headers: headers,
    );
    final data = _handleResponse(response);
    return (data as List)
        .map((e) => Stock.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Add to watchlist
  Future<void> addToWatchlist(
    int stockId,
    Map<String, dynamic> watchData,
  ) async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/watchlist'),
      headers: headers,
      body: json.encode({'stock_id': stockId, ...watchData}),
    );
    _handleResponse(response);
  }

  /// Remove from watchlist
  Future<void> removeFromWatchlist(int stockId) async {
    final headers = await _getHeaders();
    final response = await http.delete(
      Uri.parse('$baseUrl/watchlist/$stockId'),
      headers: headers,
    );
    _handleResponse(response);
  }

  // =========================
  // Authentication (Laravel Sanctum)
  // =========================

  /// Login
  Future<String> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );
    final data = _handleResponse(response);
    final token = data['token'] as String;
    await setToken(token);
    return token;
  }

  /// Register
  Future<String> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'email': email, 'password': password}),
    );
    final data = _handleResponse(response);
    final token = data['token'] as String;
    await setToken(token);
    return token;
  }

  /// Logout
  Future<void> logout() async {
    final headers = await _getHeaders();
    await http.post(Uri.parse('$baseUrl/logout'), headers: headers);
    await clearToken();
  }
}

/// API Exception
class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException(this.message, this.statusCode);

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}
