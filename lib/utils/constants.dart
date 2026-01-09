class AppConstants {
  // App Info
  static const String appName = 'Nepal Stock Trader';
  static const String appVersion = '1.0.0';

  // Firebase Collections (will be used for database)
  static const String usersCollection = 'users';
  static const String strategiesCollection = 'strategies';
  static const String tradesCollection = 'trades';
  static const String portfolioCollection = 'portfolio';

  // API Endpoints (Python Backend)
  static const String baseApiUrl =
      'YOUR_PYTHON_API_URL'; // TODO: Add your backend URL
  static const String backtestEndpoint = '/api/backtest';
  static const String priceDataEndpoint = '/api/prices';
  static const String executeTradeEndpoint = '/api/execute-trade';

  // Nepal Stock Exchange Specific
  static const String exchangeName = 'Nepal Stock Exchange (NEPSE)';
  static const String currency = 'NPR'; // Nepalese Rupee
  static const String currencySymbol = 'रू'; // Rupee symbol

  // Trading Hours (Nepal Time - NPT is UTC+5:45)
  static const int marketOpenHour = 11; // 11:00 AM
  static const int marketCloseHour = 15; // 3:00 PM

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double cardElevation = 0.0;

  // Dummy Data (for development)
  static const String dummyUserName = 'Ramesh Sharma';
  static const String dummyUserEmail = 'ramesh@example.com';
}
