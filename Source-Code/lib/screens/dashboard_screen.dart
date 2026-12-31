import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.records,
    required this.onCalculate,
    required this.onViewHistory,
    required this.onViewGuide,
  });

  final List<CalculationRecord> records;
  final VoidCallback onCalculate;
  final VoidCallback onViewHistory;
  final VoidCallback onViewGuide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final totalAnnual = records.fold<double>(
      0,
      (sum, item) => sum + item.annualLiters,
    );
    final latest = records.isNotEmpty ? records.first : null;
    final isWide = !Breakpoints.isMobile(context);

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'Collection Planner',
                subtitle: 'Estimate, compare, and plan rainwater harvesting.',
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(isWide ? 32 : 22),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [colors.primary, colors.tertiary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'READY TO PLAN?',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.white70,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Estimate your rainwater potential',
                      style: (isWide
                              ? theme.textTheme.headlineMedium
                              : theme.textTheme.headlineSmall)
                          ?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: const Text(
                        'Enter your roof dimensions, local rainfall, and surface type to calculate annual yield and recommended storage tank size.',
                        style: TextStyle(color: Colors.white70, height: 1.4),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        FilledButton.icon(
                          onPressed: onCalculate,
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: colors.primary,
                          ),
                          icon: const Icon(Icons.calculate),
                          label: const Text('Start calculation'),
                        ),
                        OutlinedButton.icon(
                          onPressed: onViewGuide,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white54),
                          ),
                          icon: const Icon(Icons.menu_book_outlined),
                          label: const Text('Read guide'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 900
                      ? 3
                      : constraints.maxWidth >= 540
                          ? 2
                          : 1;
                  final cardWidth = (constraints.maxWidth -
                          (crossAxisCount - 1) * 16) /
                      crossAxisCount;

                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: MetricCard(
                          label: 'Saved Estimates',
                          value: '${records.length}',
                          icon: Icons.folder_outlined,
                          subtitle: records.isEmpty
                              ? 'Run your first calculation'
                              : 'Stored locally on device',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: MetricCard(
                          label: 'Total Annual Yield',
                          value: _formatLiters(totalAnnual),
                          icon: Icons.water_drop_outlined,
                          subtitle: 'Combined across all saved roofs',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: MetricCard(
                          label: 'Latest Tank Size',
                          value: latest != null
                              ? _formatLiters(latest.recommendedTankLiters)
                              : '—',
                          icon: Icons.storage_outlined,
                          subtitle: latest != null
                              ? latest.roofName
                              : 'No recent estimate yet',
                        ),
                      ),
                    ],
                  );
                },
              ),
              if (records.isNotEmpty) ...[
                const SizedBox(height: 28),
                SectionHeader(
                  title: 'Recent Estimates',
                  trailing: TextButton(
                    onPressed: onViewHistory,
                    child: const Text('View all'),
                  ),
                ),
                const SizedBox(height: 12),
                ...records.take(3).map(
                      (record) => Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        color: colors.surfaceContainerLow,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: colors.primaryContainer,
                            child: Icon(
                              Icons.roofing,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          title: Text(
                            record.roofName,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            '${record.roofType} • ${record.areaSqM.toStringAsFixed(0)} m² • ${record.rainfallMm.toStringAsFixed(0)} mm/yr',
                          ),
                          trailing: Text(
                            '${_formatLiters(record.annualLiters)}/yr',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatLiters(double liters) {
    if (liters >= 1000) {
      return '${(liters / 1000).toStringAsFixed(1)} kL';
    }
    return '${liters.toStringAsFixed(0)} L';
  }
}
