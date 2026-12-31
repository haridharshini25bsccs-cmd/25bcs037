import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'book_service_screen.dart';

class ServiceOption {
  const ServiceOption({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.duration,
    required this.icon,
    required this.highlights,
  });

  final String title;
  final String subtitle;
  final String price;
  final String duration;
  final IconData icon;
  final List<String> highlights;
}

class ServiceOptionsScreen extends StatelessWidget {
  const ServiceOptionsScreen({super.key, this.onSelectService});

  final ValueChanged<ServiceOption>? onSelectService;

  static const _options = [
    ServiceOption(
      title: 'Washing',
      subtitle: 'Exterior foam wash, underbody rinse, and interior vacuuming.',
      price: '₹499',
      duration: '45 min',
      icon: Icons.local_car_wash_outlined,
      highlights: [
        'Snow-foam exterior wash',
        'Alloy & tire dressing',
        'Interior vacuum & wipe-down',
      ],
    ),
    ServiceOption(
      title: 'Repair',
      subtitle: 'Diagnostics and repair for mechanical, brake, and electrical issues.',
      price: '₹1,499+',
      duration: '2–4 hrs',
      icon: Icons.home_repair_service_outlined,
      highlights: [
        'OBD fault-code scanning',
        'Brake, clutch & suspension fixes',
        'Genuine replacement parts',
      ],
    ),
    ServiceOption(
      title: 'Servicing',
      subtitle: 'Complete periodic maintenance and 40-point safety inspection.',
      price: '₹3,499',
      duration: '3 hrs',
      icon: Icons.build_outlined,
      highlights: [
        'Air & cabin filter replacement',
        'Fluid top-up & battery check',
        'Full road-safety inspection',
      ],
    ),
    ServiceOption(
      title: 'Oil Change',
      subtitle: 'Engine oil drain, synthetic refill, and oil filter replacement.',
      price: '₹1,299',
      duration: '1 hr',
      icon: Icons.oil_barrel_outlined,
      highlights: [
        'Synthetic / semi-synthetic oil',
        'New oil filter installation',
        'Leak & pressure check',
      ],
    ),
  ];

  void _book(BuildContext context, ServiceOption option) {
    if (onSelectService != null) {
      onSelectService!(option);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const BookServiceScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Car Care Options',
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
                  title: 'Choose a Service',
                  subtitle:
                      'Washing, repair, servicing, and oil change packages.',
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 760 ? 2 : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 16) / columns;

                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: _options
                          .map(
                            (option) => SizedBox(
                              width: width,
                              child: Card(
                                color: colors.surfaceContainerLow,
                                child: Padding(
                                  padding: const EdgeInsets.all(22),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: colors.primaryContainer,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: Icon(
                                              option.icon,
                                              size: 26,
                                              color: colors.onPrimaryContainer,
                                            ),
                                          ),
                                          const SizedBox(width: 14),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  option.title,
                                                  style: theme
                                                      .textTheme.titleLarge
                                                      ?.copyWith(
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                                Text(
                                                  'Est. ${option.duration}',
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
                                          Text(
                                            option.price,
                                            style: theme.textTheme.titleMedium
                                                ?.copyWith(
                                              color: colors.primary,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 14),
                                      Text(
                                        option.subtitle,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      ...option.highlights.map(
                                        (item) => Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 6),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.check_circle_outline,
                                                size: 16,
                                                color: colors.primary,
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(child: Text(item)),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      SizedBox(
                                        width: double.infinity,
                                        child: FilledButton.tonalIcon(
                                          onPressed: () =>
                                              _book(context, option),
                                          icon: const Icon(
                                            Icons.calendar_month_outlined,
                                          ),
                                          label: Text('Book ${option.title}'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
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
