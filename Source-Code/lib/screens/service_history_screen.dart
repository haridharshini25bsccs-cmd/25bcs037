import 'package:material_ui/material_ui.dart';

import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class PastServiceRecord {
  const PastServiceRecord({
    required this.serviceTitle,
    required this.date,
    required this.serviceCenter,
    required this.odometerKm,
    required this.cost,
    required this.notes,
  });

  final String serviceTitle;
  final String date;
  final String serviceCenter;
  final int odometerKm;
  final int cost;
  final String notes;
}

class ServiceHistoryScreen extends StatelessWidget {
  const ServiceHistoryScreen({
    super.key,
    this.vehicleLabel = 'Honda City ZX • TN 37 AB 1234',
    this.records = const [
      PastServiceRecord(
        serviceTitle: 'Oil Change',
        date: '12 Nov 2026',
        serviceCenter: 'City Auto Service Hub',
        odometerKm: 23400,
        cost: 1299,
        notes: 'Replaced engine oil (5W-30 synthetic) and oil filter.',
      ),
      PastServiceRecord(
        serviceTitle: 'Wheel Alignment & Balancing',
        date: '28 Aug 2026',
        serviceCenter: 'Express Tire & Care',
        odometerKm: 20150,
        cost: 999,
        notes: 'Four-wheel alignment completed with tire rotation.',
      ),
      PastServiceRecord(
        serviceTitle: 'Periodic Maintenance',
        date: '14 Apr 2026',
        serviceCenter: 'Metro Motors Authorized Center',
        odometerKm: 16200,
        cost: 3499,
        notes: 'Air filter, cabin filter, brake inspection, and fluid top-up.',
      ),
      PastServiceRecord(
        serviceTitle: 'Washing & Interior Detailing',
        date: '05 Feb 2026',
        serviceCenter: 'Express Tire & Care',
        odometerKm: 14100,
        cost: 699,
        notes: 'Foam wash, underbody rinse, and cabin vacuuming.',
      ),
    ],
  });

  final String vehicleLabel;
  final List<PastServiceRecord> records;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final totalSpent = records.fold<int>(0, (sum, r) => sum + r.cost);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Service History',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: 'Previous Services',
                  subtitle: vehicleLabel,
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 540 ? 2 : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 16) / columns;

                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Completed Services',
                            value: '${records.length}',
                            icon: Icons.history_outlined,
                            subtitle: 'Recorded service visits',
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Total Spent',
                            value: '₹$totalSpent',
                            icon: Icons.receipt_long_outlined,
                            subtitle: 'Across all past visits',
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                ...records.map(
                  (record) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    color: colors.surfaceContainerLow,
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: colors.primaryContainer,
                                child: Icon(
                                  Icons.build_outlined,
                                  size: 20,
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      record.serviceTitle,
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${record.date} • ${record.odometerKm} km',
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: colors.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '₹${record.cost}',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: colors.onSurface,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            record.notes,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 15,
                                color: colors.onSurfaceVariant,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                record.serviceCenter,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
