import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

enum BookingStatus {
  booked('Booked', 0.25),
  inProgress('In Progress', 0.60),
  ready('Ready for Pickup', 0.90),
  completed('Completed', 1.0);

  const BookingStatus(this.label, this.progress);

  final String label;
  final double progress;
}

class BookedServiceStatus {
  const BookedServiceStatus({
    required this.bookingId,
    required this.vehicleLabel,
    required this.serviceTitle,
    required this.serviceCenter,
    required this.scheduledDate,
    required this.eta,
    required this.status,
  });

  final String bookingId;
  final String vehicleLabel;
  final String serviceTitle;
  final String serviceCenter;
  final String scheduledDate;
  final String eta;
  final BookingStatus status;
}

class ServiceStatusScreen extends StatefulWidget {
  const ServiceStatusScreen({
    super.key,
    this.items = const [
      BookedServiceStatus(
        bookingId: 'BK-2041',
        vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
        serviceTitle: 'Periodic Maintenance',
        serviceCenter: 'City Auto Service Hub',
        scheduledDate: '31 Dec 2026 • 10:00 AM',
        eta: 'Est. ready by 01:30 PM',
        status: BookingStatus.inProgress,
      ),
      BookedServiceStatus(
        bookingId: 'BK-2038',
        vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
        serviceTitle: 'Washing',
        serviceCenter: 'Express Tire & Care',
        scheduledDate: '31 Dec 2026 • 09:00 AM',
        eta: 'Ready at service bay 2',
        status: BookingStatus.ready,
      ),
      BookedServiceStatus(
        bookingId: 'BK-2045',
        vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
        serviceTitle: 'Wheel Alignment & Balancing',
        serviceCenter: 'Metro Motors Authorized Center',
        scheduledDate: '05 Jan 2027 • 02:00 PM',
        eta: 'Confirmed slot',
        status: BookingStatus.booked,
      ),
      BookedServiceStatus(
        bookingId: 'BK-2019',
        vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
        serviceTitle: 'Oil Change',
        serviceCenter: 'City Auto Service Hub',
        scheduledDate: '12 Nov 2026 • 11:00 AM',
        eta: 'Delivered',
        status: BookingStatus.completed,
      ),
    ],
  });

  final List<BookedServiceStatus> items;

  @override
  State<ServiceStatusScreen> createState() => _ServiceStatusScreenState();
}

class _ServiceStatusScreenState extends State<ServiceStatusScreen> {
  BookingStatus? _selectedFilter;

  Color _statusColor(ColorScheme colors, BookingStatus status) =>
      switch (status) {
        BookingStatus.booked => colors.secondary,
        BookingStatus.inProgress => colors.primary,
        BookingStatus.ready => colors.tertiary,
        BookingStatus.completed => Colors.green.shade700,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filtered = _selectedFilter == null
        ? widget.items
        : widget.items.where((e) => e.status == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Service Status',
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
                  title: 'Track Booked Services',
                  subtitle: 'Live status updates for your current and past bookings.',
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: const Text('All'),
                          selected: _selectedFilter == null,
                          onSelected: (_) =>
                              setState(() => _selectedFilter = null),
                        ),
                      ),
                      ...BookingStatus.values.map(
                        (status) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(status.label),
                            selected: _selectedFilter == status,
                            onSelected: (_) =>
                                setState(() => _selectedFilter = status),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const EmptyState(
                    icon: Icons.assignment_outlined,
                    title: 'No bookings in this status',
                    subtitle: 'Select another filter to view your booked services.',
                  )
                else
                  ...filtered.map((item) {
                    final tint = _statusColor(colors, item.status);
                    return Card(
                      margin: const EdgeInsets.only(bottom: 14),
                      color: colors.surfaceContainerLow,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.serviceTitle,
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${item.bookingId} • ${item.vehicleLabel}',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: tint.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    item.status.label,
                                    style: TextStyle(
                                      color: tint,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: item.status.progress,
                                minHeight: 8,
                                color: tint,
                                backgroundColor:
                                    tint.withValues(alpha: 0.15),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 16,
                              runSpacing: 6,
                              children: [
                                _MetaText(
                                  icon: Icons.location_on_outlined,
                                  text: item.serviceCenter,
                                ),
                                _MetaText(
                                  icon: Icons.calendar_today_outlined,
                                  text: item.scheduledDate,
                                ),
                                _MetaText(
                                  icon: Icons.schedule_outlined,
                                  text: item.eta,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaText extends StatelessWidget {
  const _MetaText({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: colors.onSurfaceVariant),
        const SizedBox(width: 5),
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
