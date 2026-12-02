import 'package:flutter/material.dart';

import 'core/theme/esf_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EsfApp());
}

class EsfApp extends StatefulWidget {
  const EsfApp({super.key});

  @override
  State<EsfApp> createState() => _EsfAppState();
}

class _EsfAppState extends State<EsfApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _handleThemeModeChanged(ThemeMode mode) {
    setState(() => _themeMode = mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مجمع کبوتران مسافتی اصفهان',
      theme: EsfTheme.light(),
      darkTheme: EsfTheme.dark(),
      themeMode: _themeMode,
      home: HomePage(
        themeMode: _themeMode,
        onThemeModeChanged: _handleThemeModeChanged,
      ),
    );
  }
}