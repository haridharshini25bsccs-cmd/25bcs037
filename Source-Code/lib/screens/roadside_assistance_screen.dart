import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class AssistanceContact {
  const AssistanceContact({
    required this.title,
    required this.description,
    required this.phone,
    required this.responseTime,
    required this.icon,
  });

  final String title;
  final String description;
  final String phone;
  final String responseTime;
  final IconData icon;
}

class RoadsideAssistanceScreen extends StatelessWidget {
  const RoadsideAssistanceScreen({super.key});

  static const _contacts = [
    AssistanceContact(
      title: 'Towing Service',
      description: 'Flatbed and wheel-lift towing to the nearest center.',
      phone: '1800-102-8697',
      responseTime: '20–30 min ETA',
      icon: Icons.local_shipping_outlined,
    ),
    AssistanceContact(
      title: 'Flat Tire / Puncture',
      description: 'On-spot spare replacement or tubeless puncture repair.',
      phone: '+91 422 256 9011',
      responseTime: '15–25 min ETA',
      icon: Icons.tire_repair_outlined,
    ),
    AssistanceContact(
      title: 'Battery Jump-Start',
      description: 'Emergency jump-start or battery replacement support.',
      phone: '+91 422 256 9022',
      responseTime: '20–30 min ETA',
      icon: Icons.battery_charging_full_outlined,
    ),
    AssistanceContact(
      title: 'Fuel Delivery',
      description: 'Emergency petrol or diesel delivery (up to 5 liters).',
      phone: '+91 422 256 9033',
      responseTime: '25–40 min ETA',
      icon: Icons.local_gas_station_outlined,
    ),
    AssistanceContact(
      title: 'Key Lockout Help',
      description: 'Non-destructive vehicle unlocking assistance.',
      phone: '+91 422 256 9044',
      responseTime: '20–35 min ETA',
      icon: Icons.key_outlined,
    ),
    AssistanceContact(
      title: 'Accident & Insurance Desk',
      description: '24/7 claim guidance and emergency dispatch.',
      phone: '1800-266-7780',
      responseTime: 'Immediate support',
      icon: Icons.health_and_safety_outlined,
    ),
  ];

  void _call(BuildContext context, String label, String phone) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Calling $label: $phone')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Roadside Assistance',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colors.errorContainer,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '24/7 EMERGENCY HELPLINE',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.onErrorContainer,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '1800-103-4567',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: colors.onErrorContainer,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Toll-free support for breakdowns and emergencies.',
                            style: TextStyle(color: colors.onErrorContainer),
                          ),
                        ],
                      ),
                      FilledButton.icon(
                        onPressed: () =>
                            _call(context, '24/7 Helpline', '1800-103-4567'),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.error,
                          foregroundColor: colors.onError,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                        ),
                        icon: const Icon(Icons.call),
                        label: const Text('Call Now'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const SectionHeader(
                  title: 'Assistance Contacts',
                  subtitle: 'Direct helplines for common roadside issues.',
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 800 ? 2 : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 16) / columns;

                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: _contacts
                          .map(
                            (contact) => SizedBox(
                              width: width,
                              child: Card(
                                color: colors.surfaceContainerLow,
                                child: Padding(
                                  padding: const EdgeInsets.all(18),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: colors.primaryContainer,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Icon(
                                              contact.icon,
                                              color: colors.onPrimaryContainer,
                                              size: 22,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  contact.title,
                                                  style: theme
                                                      .textTheme.titleMedium
                                                      ?.copyWith(
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                                Text(
                                                  contact.responseTime,
                                                  style: theme
                                                      .textTheme.bodySmall
                                                      ?.copyWith(
                                                    color: colors.primary,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        contact.description,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              contact.phone,
                                              style: theme.textTheme.titleSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                          FilledButton.tonalIcon(
                                            onPressed: () => _call(
                                              context,
                                              contact.title,
                                              contact.phone,
                                            ),
                                            icon: const Icon(
                                              Icons.call_outlined,
                                              size: 16,
                                            ),
                                            label: const Text('Call'),
                                          ),
                                        ],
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
