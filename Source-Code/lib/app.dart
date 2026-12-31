import 'package:material_ui/material_ui.dart';

import 'models/calculation_record.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'services/history_service.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_layout.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final HistoryService _historyService = HistoryService();

  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  List<CalculationRecord> _records = const [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final loaded = await _historyService.loadRecords();
    if (!mounted) return;
    setState(() {
      _records = loaded;
      _isLoading = false;
    });
  }

  Future<void> _addRecord(CalculationRecord record) async {
    final updated = [record, ..._records];
    setState(() {
      _records = updated;
      _selectedIndex = 2;
    });
    await _historyService.saveRecords(updated);
  }

  Future<void> _deleteRecord(String id) async {
    final updated = _records.where((r) => r.id != id).toList();
    setState(() => _records = updated);
    await _historyService.saveRecords(updated);
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = switch (_themeMode) {
        ThemeMode.light => ThemeMode.dark,
        ThemeMode.dark => ThemeMode.light,
        ThemeMode.system => ThemeMode.dark,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RainWater Planner',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _AppShell(
        selectedIndex: _selectedIndex,
        onSelectIndex: (index) => setState(() => _selectedIndex = index),
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
        records: _records,
        isLoading: _isLoading,
        onSaveRecord: _addRecord,
        onDeleteRecord: _deleteRecord,
      ),
    );
  }
}

class _AppShell extends StatelessWidget {
  const _AppShell({
    required this.selectedIndex,
    required this.onSelectIndex,
    required this.themeMode,
    required this.onToggleTheme,
    required this.records,
    required this.isLoading,
    required this.onSaveRecord,
    required this.onDeleteRecord,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final List<CalculationRecord> records;
  final bool isLoading;
  final Future<void> Function(CalculationRecord) onSaveRecord;
  final Future<void> Function(String) onDeleteRecord;

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.calculate_outlined),
      selectedIcon: Icon(Icons.calculate),
      label: 'Calculate',
    ),
    NavigationDestination(
      icon: Icon(Icons.history_outlined),
      selectedIcon: Icon(Icons.history),
      label: 'History',
    ),
    NavigationDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book),
      label: 'Guide',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    final isDesktop = Breakpoints.isDesktop(context);
    final colors = Theme.of(context).colorScheme;
    final isDark = themeMode == ThemeMode.dark;

    final screens = <Widget>[
      DashboardScreen(
        records: records,
        onCalculate: () => onSelectIndex(1),
        onViewHistory: () => onSelectIndex(2),
        onViewGuide: () => onSelectIndex(3),
      ),
      CalculatorScreen(onSave: onSaveRecord),
      HistoryScreen(
        records: records,
        isLoading: isLoading,
        onDelete: onDeleteRecord,
        onNewCalculation: () => onSelectIndex(1),
      ),
      const GuideScreen(),
    ];

    final body = IndexedStack(index: selectedIndex, children: screens);

    if (isMobile) {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'RainWater',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          actions: [
            IconButton(
              tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
              onPressed: onToggleTheme,
              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            ),
          ],
        ),
        body: body,
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onSelectIndex,
          destinations: _destinations,
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: isDesktop,
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelectIndex,
            backgroundColor: colors.surfaceContainerLow,
            leading: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 20,
                horizontal: isDesktop ? 16 : 0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.water_drop,
                      color: colors.onPrimary,
                      size: 20,
                    ),
                  ),
                  if (isDesktop) ...[
                    const SizedBox(width: 10),
                    Text(
                      'RainWater',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ],
                ],
              ),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: IconButton(
                    tooltip:
                        isDark ? 'Switch to light mode' : 'Switch to dark mode',
                    onPressed: onToggleTheme,
                    icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                  ),
                ),
              ),
            ),
            destinations: _destinations
                .map(
                  (d) => NavigationRailDestination(
                    icon: d.icon,
                    selectedIcon: d.selectedIcon,
                    label: Text(d.label),
                  ),
                )
                .toList(),
          ),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(child: body),
        ],
      ),
    );
  }
}
