import 'package:flutter/material.dart';

import 'l10n.dart';
import 'screens/crops_screen.dart';
import 'screens/diagnosis_screen.dart';
import 'screens/home_screen.dart';
import 'screens/market_screen.dart';
import 'screens/scanner_screen.dart';
import 'theme.dart';

void main() => runApp(const AgriSmartApp());

class AgriSmartApp extends StatelessWidget {
  const AgriSmartApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'AgriSmart',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const AppShell(),
      );
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  AppLanguage _language = AppLanguage.fr;

  void _goTo(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(language: _language, onOpenTab: _goTo),
      const ScannerScreen(),
      const DiagnosisScreen(),
      const CropsScreen(),
      const MarketScreen(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌿 AgriSmart', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: "Langue de l'accueil",
            initialValue: _language,
            onSelected: (value) => setState(() => _language = value),
            itemBuilder: (context) =>
                [for (final l in AppLanguage.values) PopupMenuItem(value: l, child: Text(l.label))],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(_language.short, style: const TextStyle(color: AppColors.leaf, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.qr_code_scanner), label: 'Scanner'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Diagnostic'),
          NavigationDestination(icon: Icon(Icons.eco_outlined), label: 'Cultures'),
          NavigationDestination(icon: Icon(Icons.shopping_cart_outlined), label: 'Marché'),
        ],
      ),
    );
  }
}
