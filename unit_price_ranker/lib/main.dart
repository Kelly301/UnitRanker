import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_price_ranker/managers/preferences_manager.dart';
import 'package:unit_price_ranker/models/product_list.dart';
import 'package:unit_price_ranker/pages/home_page.dart';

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

    setState(() {
      _getDarkMode();
    });
  }

  Future<void> _getDarkMode() async {
    _darkMode = await _prefsManager.getDarkMode();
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
      theme: _darkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        body: Center(
          child: HomePage(darkMode: _darkMode, onThemeChanged: _setDarkMode),
        ),
      ),
    );
  }
}
