import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'book_service_screen.dart';

class ServiceCenter {
  const ServiceCenter({
    required this.name,
    required this.address,
    required this.distanceKm,
    required this.rating,
    required this.hours,
    required this.phone,
    required this.email,
  });

  final String name;
  final String address;
  final double distanceKm;
  final double rating;
  final String hours;
  final String phone;
  final String email;
}

class ServiceCentersScreen extends StatefulWidget {
  const ServiceCentersScreen({super.key});

  @override
  State<ServiceCentersScreen> createState() => _ServiceCentersScreenState();
}

class _ServiceCentersScreenState extends State<ServiceCentersScreen> {
  static const _centers = [
    ServiceCenter(
      name: 'City Auto Service Hub',
      address: '42 Avinashi Road, Peelamedu, Coimbatore',
      distanceKm: 1.8,
      rating: 4.8,
      hours: '8:30 AM – 7:30 PM',
      phone: '+91 422 256 7810',
      email: 'care@cityautohub.in',
    ),
    ServiceCenter(
      name: 'Express Tire & Care',
      address: '118 Mettupalayam Road, RS Puram, Coimbatore',
      distanceKm: 3.2,
      rating: 4.6,
      hours: '9:00 AM – 7:00 PM',
      phone: '+91 422 247 3390',
      email: 'support@expresstirecare.in',
    ),
    ServiceCenter(
      name: 'Metro Motors Authorized Center',
      address: '75 Trichy Road, Singanallur, Coimbatore',
      distanceKm: 4.5,
      rating: 4.7,
      hours: '8:00 AM – 8:00 PM',
      phone: '+91 422 259 1122',
      email: 'service@metromotors.in',
    ),
    ServiceCenter(
      name: 'Highway Quick Service',
      address: '12 Bypass Road, Gandhipuram, Coimbatore',
      distanceKm: 5.1,
      rating: 4.5,
      hours: '9:00 AM – 6:30 PM',
      phone: '+91 98422 66401',
      email: 'hello@highwayquickservice.in',
    ),
  ];

  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filtered = _centers.where((center) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return center.name.toLowerCase().contains(q) ||
          center.address.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Nearby Service Centers',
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
                  title: 'Find a Center',
                  subtitle: 'Authorized and trusted workshops near you.',
                ),
                const SizedBox(height: 16),
                TextField(
                  onChanged: (value) => setState(() => _query = value.trim()),
                  decoration: const InputDecoration(
                    hintText: 'Search by center name or area...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const EmptyState(
                    icon: Icons.location_off_outlined,
                    title: 'No service centers found',
                    subtitle: 'Try searching for a different name or area.',
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 820 ? 2 : 1;
                      final width =
                          (constraints.maxWidth - (columns - 1) * 16) / columns;

                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: filtered
                            .map(
                              (center) => SizedBox(
                                width: width,
                                child: Card(
                                  color: colors.surfaceContainerLow,
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                center.name,
                                                style: theme
                                                    .textTheme.titleMedium
                                                    ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 4,
                                              ),
                                              decoration: BoxDecoration(
                                                color: colors.primaryContainer,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Icons.star_rounded,
                                                    size: 16,
                                                    color: colors
                                                        .onPrimaryContainer,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    center.rating
                                                        .toStringAsFixed(1),
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: colors
                                                          .onPrimaryContainer,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        _InfoRow(
                                          icon: Icons.location_on_outlined,
                                          text:
                                              '${center.address} (${center.distanceKm.toStringAsFixed(1)} km)',
                                        ),
                                        const SizedBox(height: 6),
                                        _InfoRow(
                                          icon: Icons.schedule_outlined,
                                          text: center.hours,
                                        ),
                                        const SizedBox(height: 6),
                                        _InfoRow(
                                          icon: Icons.phone_outlined,
                                          text: center.phone,
                                        ),
                                        const SizedBox(height: 6),
                                        _InfoRow(
                                          icon: Icons.email_outlined,
                                          text: center.email,
                                        ),
                                        const SizedBox(height: 14),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: OutlinedButton.icon(
                                                onPressed: () {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'Call ${center.name}: ${center.phone}',
                                                      ),
                                                    ),
                                                  );
                                                },
                                                icon: const Icon(
                                                  Icons.call_outlined,
                                                  size: 18,
                                                ),
                                                label: const Text('Call'),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: FilledButton.icon(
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
                                                label: const Text('Book'),
                                              ),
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: colors.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
