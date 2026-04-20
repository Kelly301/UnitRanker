import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/managers/preferences_manager.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/pages/home_page.dart';
import 'package:unit_price_ranker/styling/app_colors.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => ProductList(), child: MainApp()),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final PreferencesManager _prefsManager = PreferencesManager.instance;
  bool _darkMode = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final darkMode = await _prefsManager.getDarkMode();

    if (!mounted) return;

    setState(() {
      _darkMode = darkMode;
    });
  }

  void _setDarkMode(bool value) async {
    setState(() {
      _darkMode = value;
    });
    await _prefsManager.setDarkMode(value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Tracker',
      theme: ThemeData(
        // Reference (https://pub.dev/packages/google_fonts): Learend how to install package and use google fonts
        textTheme: GoogleFonts.merriweatherTextTheme(),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          tertiary: AppColors.accent,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.secondary,
          foregroundColor: Colors.white,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.merriweatherTextTheme(
          ThemeData.dark().textTheme,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.secondary,
          foregroundColor: Colors.black,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondary,
            foregroundColor: Colors.black,
          ),
        ),
      ),
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        body: Center(
          child: HomePage(darkMode: _darkMode, onThemeChanged: _setDarkMode),
        ),
      ),
    );
  }
}
