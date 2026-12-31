import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class AdminBooking {
  const AdminBooking({
    required this.id,
    required this.customerName,
    required this.vehicle,
    required this.service,
    required this.center,
    required this.dateTime,
    required this.mechanic,
    required this.amount,
    required this.status,
  });

  final String id;
  final String customerName;
  final String vehicle;
  final String service;
  final String center;
  final String dateTime;
  final String mechanic;
  final int amount;
  final String status;

  AdminBooking copyWith({
    String? mechanic,
    String? status,
  }) =>
      AdminBooking(
        id: id,
        customerName: customerName,
        vehicle: vehicle,
        service: service,
        center: center,
        dateTime: dateTime,
        mechanic: mechanic ?? this.mechanic,
        amount: amount,
        status: status ?? this.status,
      );
}

class ManageBookingsScreen extends StatefulWidget {
  const ManageBookingsScreen({super.key});

  @override
  State<ManageBookingsScreen> createState() => _ManageBookingsScreenState();
}

class _ManageBookingsScreenState extends State<ManageBookingsScreen> {
  static const _statuses = [
    'Pending',
    'Confirmed',
    'In Progress',
    'Completed',
    'Cancelled',
  ];

  static const _mechanics = [
    'Arun Kumar',
    'Karthik Raj',
    'Senthil Nathan',
    'Praveen Kumar',
  ];

  final List<AdminBooking> _bookings = [
    const AdminBooking(
      id: 'BK-2041',
      customerName: 'Haridharshini',
      vehicle: 'Honda City ZX • TN 37 AB 1234',
      service: 'Periodic Maintenance',
      center: 'City Auto Service Hub',
      dateTime: '31 Dec 2026 • 10:00 AM',
      mechanic: 'Arun Kumar',
      amount: 3499,
      status: 'In Progress',
    ),
    const AdminBooking(
      id: 'BK-2045',
      customerName: 'Karthik M.',
      vehicle: 'Hyundai i20 • TN 37 CD 5678',
      service: 'Wheel Alignment & Balancing',
      center: 'Express Tire & Care',
      dateTime: '02 Jan 2027 • 02:00 PM',
      mechanic: 'Karthik Raj',
      amount: 999,
      status: 'Pending',
    ),
    const AdminBooking(
      id: 'BK-2038',
      customerName: 'Priya S.',
      vehicle: 'Toyota Corolla • TN 38 EF 9012',
      service: 'Washing',
      center: 'Metro Motors Center',
      dateTime: '30 Dec 2026 • 09:00 AM',
      mechanic: 'Praveen Kumar',
      amount: 499,
      status: 'Completed',
    ),
  ];

  String? _filterStatus;
  String _query = '';

  void _updateBooking(int index, {String? status, String? mechanic}) {
    setState(() {
      _bookings[index] = _bookings[index].copyWith(
        status: status,
        mechanic: mechanic,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Updated booking ${_bookings[index].id}.'),
      ),
    );
  }

  void _openEditSheet(int index) {
    final booking = _bookings[index];
    String draftStatus = booking.status;
    String draftMechanic = booking.mechanic;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Update ${booking.id}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 6),
              Text('${booking.customerName} • ${booking.service}'),
              const SizedBox(height: 18),
              DropdownButtonFormField<String>(
                initialValue: draftStatus,
                decoration: const InputDecoration(
                  labelText: 'Booking Status',
                  border: OutlineInputBorder(),
                ),
                items: _statuses
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setModalState(() => draftStatus = value);
                  }
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: draftMechanic,
                decoration: const InputDecoration(
                  labelText: 'Assigned Mechanic',
                  border: OutlineInputBorder(),
                ),
                items: _mechanics
                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setModalState(() => draftMechanic = value);
                  }
                },
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _updateBooking(
                    index,
                    status: draftStatus,
                    mechanic: draftMechanic,
                  );
                },
                child: const Text('Save Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filtered = _bookings.asMap().entries.where((entry) {
      final b = entry.value;
      if (_filterStatus != null && b.status != _filterStatus) return false;
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return b.id.toLowerCase().contains(q) ||
          b.customerName.toLowerCase().contains(q) ||
          b.service.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manage Bookings',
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
                  title: 'All Bookings',
                  subtitle: 'Review details, assign mechanics, and update status.',
                ),
                const SizedBox(height: 16),
                TextField(
                  onChanged: (value) => setState(() => _query = value.trim()),
                  decoration: const InputDecoration(
                    hintText: 'Search by booking ID, customer, or service...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: const Text('All'),
                          selected: _filterStatus == null,
                          onSelected: (_) =>
                              setState(() => _filterStatus = null),
                        ),
                      ),
                      ..._statuses.map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(s),
                            selected: _filterStatus == s,
                            onSelected: (_) =>
                                setState(() => _filterStatus = s),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const EmptyState(
                    icon: Icons.event_busy_outlined,
                    title: 'No matching bookings',
                    subtitle: 'Try a different search term or status filter.',
                  )
                else
                  ...filtered.map((entry) {
                    final index = entry.key;
                    final b = entry.value;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      color: colors.surfaceContainerLow,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${b.service} (${b.id})',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Chip(
                                  label: Text(b.status),
                                  visualDensity: VisualDensity.compact,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${b.customerName} • ${b.vehicle}',
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${b.center} • ${b.dateTime}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Mechanic: ${b.mechanic} • ₹${b.amount}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                FilledButton.tonalIcon(
                                  onPressed: () => _openEditSheet(index),
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    size: 16,
                                  ),
                                  label: const Text('Update'),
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
