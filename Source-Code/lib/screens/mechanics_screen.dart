import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'book_service_screen.dart';

class MechanicProfile {
  const MechanicProfile({
    required this.name,
    required this.specialty,
    required this.experienceYears,
    required this.rating,
    required this.isAvailable,
    required this.availabilityText,
  });

  final String name;
  final String specialty;
  final int experienceYears;
  final double rating;
  final bool isAvailable;
  final String availabilityText;
}

class MechanicsScreen extends StatefulWidget {
  const MechanicsScreen({super.key});

  @override
  State<MechanicsScreen> createState() => _MechanicsScreenState();
}

class _MechanicsScreenState extends State<MechanicsScreen> {
  static const _mechanics = [
    MechanicProfile(
      name: 'Arun Kumar',
      specialty: 'Engine & Periodic Maintenance',
      experienceYears: 9,
      rating: 4.9,
      isAvailable: true,
      availabilityText: 'Available today • 10:00 AM',
    ),
    MechanicProfile(
      name: 'Karthik Raj',
      specialty: 'Brake & Suspension Specialist',
      experienceYears: 7,
      rating: 4.7,
      isAvailable: true,
      availabilityText: 'Available today • 01:30 PM',
    ),
    MechanicProfile(
      name: 'Senthil Nathan',
      specialty: 'Electrical & OBD Diagnostics',
      experienceYears: 11,
      rating: 4.8,
      isAvailable: false,
      availabilityText: 'Next slot: Tomorrow • 09:30 AM',
    ),
    MechanicProfile(
      name: 'Praveen Kumar',
      specialty: 'AC, Oil & Quick Service',
      experienceYears: 5,
      rating: 4.6,
      isAvailable: true,
      availabilityText: 'Available today • 03:30 PM',
    ),
  ];

  bool _onlyAvailable = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filtered = _onlyAvailable
        ? _mechanics.where((m) => m.isAvailable).toList()
        : _mechanics;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Certified Mechanics',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Meet Our Mechanics',
                  subtitle: 'View experience, ratings, and live availability.',
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: !_onlyAvailable,
                      onSelected: (_) =>
                          setState(() => _onlyAvailable = false),
                    ),
                    FilterChip(
                      label: const Text('Available Now'),
                      selected: _onlyAvailable,
                      onSelected: (_) =>
                          setState(() => _onlyAvailable = true),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const EmptyState(
                    icon: Icons.person_off_outlined,
                    title: 'No mechanics available right now',
                    subtitle: 'Switch to All to check upcoming slots.',
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 780 ? 2 : 1;
                      final width =
                          (constraints.maxWidth - (columns - 1) * 16) / columns;

                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: filtered.map((mechanic) {
                          final statusColor = mechanic.isAvailable
                              ? Colors.green.shade700
                              : colors.outline;
                          return SizedBox(
                            width: width,
                            child: Card(
                              color: colors.surfaceContainerLow,
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 24,
                                          backgroundColor:
                                              colors.primaryContainer,
                                          child: Text(
                                            mechanic.name[0],
                                            style: TextStyle(
                                              fontWeight: FontWeight.w800,
                                              color: colors.onPrimaryContainer,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                mechanic.name,
                                                style: theme
                                                    .textTheme.titleMedium
                                                    ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              Text(
                                                mechanic.specialty,
                                                style: theme
                                                    .textTheme.bodySmall
                                                    ?.copyWith(
                                                  color:
                                                      colors.onSurfaceVariant,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: statusColor.withValues(
                                              alpha: 0.14,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Text(
                                            mechanic.isAvailable
                                                ? 'Available'
                                                : 'Busy',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: statusColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 14),
                                    Wrap(
                                      spacing: 16,
                                      runSpacing: 6,
                                      children: [
                                        _ChipStat(
                                          icon: Icons.workspace_premium_outlined,
                                          text:
                                              '${mechanic.experienceYears} yrs exp',
                                        ),
                                        _ChipStat(
                                          icon: Icons.star_rounded,
                                          text: mechanic.rating
                                              .toStringAsFixed(1),
                                        ),
                                        _ChipStat(
                                          icon: Icons.schedule_outlined,
                                          text: mechanic.availabilityText,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 14),
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton.tonalIcon(
                                        onPressed: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute<void>(
                                              builder: (_) =>
                                                  const BookServiceScreen(),
                                            ),
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.calendar_month_outlined,
                                          size: 18,
                                        ),
                                        label: Text(
                                          mechanic.isAvailable
                                              ? 'Book with ${mechanic.name.split(' ').first}'
                                              : 'Schedule Next Slot',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChipStat extends StatelessWidget {
  const _ChipStat({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: colors.onSurfaceVariant),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
