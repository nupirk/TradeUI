import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'utils/constants.dart';
import 'services/auth_service.dart';

void main() async {
  ///Ensures Flutter is initialized before running the app
  WidgetsFlutterBinding.ensureInitialized();

  ///Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  /// Set the status bar style (the top bar with time, battery, etc.)
  /// This makes the status bar icons white for dark theme
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  /// Launch the app
  runApp(const NepalStockTradingApp());
}

/// It defines app-wide settings like theme, routes, etc.
class NepalStockTradingApp extends StatelessWidget {
  const NepalStockTradingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      /// App title (shown in task switcher)
      title: AppConstants.appName,

      /// Theme configuration
      /// We use our custom dark theme from app_theme.dart
      theme: AppTheme.darkTheme(),

      /// For now, we only have dark theme, but you can add:
      /// themeMode: ThemeMode.system, // Auto switch based on device settings
      /// theme: AppTheme.lightTheme(), // Light theme for day mode

      /// Disable the debug banner in top-right corner
      debugShowCheckedModeBanner: false,

      ///Home screen - Check auth state to show login or dashboard
      home: StreamBuilder(
        stream: AuthService().authStateChanges,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              backgroundColor: AppTheme.backgroundDark,
              body: Center(
                child: CircularProgressIndicator(color: AppTheme.primary),
              ),
            );
          }

          if (snapshot.hasData) {
            return const DashboardScreen();
          }

          return const LoginScreen();
        },
      ),
    );
  }
}
