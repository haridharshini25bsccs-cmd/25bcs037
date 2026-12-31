import 'package:material_ui/material_ui.dart';

import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

enum _AdminSection { users, bookings, centers }

class _ManagedUser {
  const _ManagedUser({
    required this.name,
    required this.email,
    required this.vehicles,
    required this.isActive,
  });

  final String name;
  final String email;
  final int vehicles;
  final bool isActive;

  _ManagedUser copyWith({bool? isActive}) => _ManagedUser(
        name: name,
        email: email,
        vehicles: vehicles,
        isActive: isActive ?? this.isActive,
      );
}

class _ManagedBooking {
  const _ManagedBooking({
    required this.id,
    required this.customer,
    required this.service,
    required this.center,
    required this.status,
  });

  final String id;
  final String customer;
  final String service;
  final String center;
  final String status;

  _ManagedBooking copyWith({String? status}) => _ManagedBooking(
        id: id,
        customer: customer,
        service: service,
        center: center,
        status: status ?? this.status,
      );
}

class _ManagedCenter {
  const _ManagedCenter({
    required this.name,
    required this.area,
    required this.phone,
    required this.isOpen,
  });

  final String name;
  final String area;
  final String phone;
  final bool isOpen;

  _ManagedCenter copyWith({bool? isOpen}) => _ManagedCenter(
        name: name,
        area: area,
        phone: phone,
        isOpen: isOpen ?? this.isOpen,
      );
}

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  _AdminSection _section = _AdminSection.users;

  final List<_ManagedUser> _users = [
    const _ManagedUser(
      name: 'Haridharshini',
      email: 'haridharshini@example.com',
      vehicles: 1,
      isActive: true,
    ),
    const _ManagedUser(
      name: 'Karthik M.',
      email: 'karthik.m@example.com',
      vehicles: 2,
      isActive: true,
    ),
    const _ManagedUser(
      name: 'Priya S.',
      email: 'priya.s@example.com',
      vehicles: 1,
      isActive: false,
    ),
  ];

  final List<_ManagedBooking> _bookings = [
    const _ManagedBooking(
      id: 'BK-2041',
      customer: 'Haridharshini',
      service: 'Periodic Maintenance',
      center: 'City Auto Service Hub',
      status: 'In Progress',
    ),
    const _ManagedBooking(
      id: 'BK-2045',
      customer: 'Karthik M.',
      service: 'Wheel Alignment',
      center: 'Express Tire & Care',
      status: 'Pending',
    ),
    const _ManagedBooking(
      id: 'BK-2038',
      customer: 'Priya S.',
      service: 'Washing',
      center: 'Metro Motors Center',
      status: 'Completed',
    ),
  ];

  final List<_ManagedCenter> _centers = [
    const _ManagedCenter(
      name: 'City Auto Service Hub',
      area: 'Peelamedu',
      phone: '+91 422 256 7810',
      isOpen: true,
    ),
    const _ManagedCenter(
      name: 'Express Tire & Care',
      area: 'RS Puram',
      phone: '+91 422 247 3390',
      isOpen: true,
    ),
    const _ManagedCenter(
      name: 'Metro Motors Center',
      area: 'Singanallur',
      phone: '+91 422 259 1122',
      isOpen: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Admin Panel',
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
                  title: 'Management Console',
                  subtitle: 'Manage users, bookings, and service centers.',
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 820
                        ? 3
                        : constraints.maxWidth >= 520
                            ? 2
                            : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 16) / columns;

                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Users',
                            value: '${_users.length}',
                            icon: Icons.people_outline,
                            subtitle:
                                '${_users.where((u) => u.isActive).length} active',
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Bookings',
                            value: '${_bookings.length}',
                            icon: Icons.event_note_outlined,
                            subtitle:
                                '${_bookings.where((b) => b.status != 'Completed').length} open',
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Service Centers',
                            value: '${_centers.length}',
                            icon: Icons.storefront_outlined,
                            subtitle:
                                '${_centers.where((c) => c.isOpen).length} open now',
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                SegmentedButton<_AdminSection>(
                  segments: const [
                    ButtonSegment(
                      value: _AdminSection.users,
                      icon: Icon(Icons.people_outline),
                      label: Text('Users'),
                    ),
                    ButtonSegment(
                      value: _AdminSection.bookings,
                      icon: Icon(Icons.event_note_outlined),
                      label: Text('Bookings'),
                    ),
                    ButtonSegment(
                      value: _AdminSection.centers,
                      icon: Icon(Icons.storefront_outlined),
                      label: Text('Centers'),
                    ),
                  ],
                  selected: {_section},
                  onSelectionChanged: (values) =>
                      setState(() => _section = values.first),
                ),
                const SizedBox(height: 20),
                if (_section == _AdminSection.users)
                  ..._users.asMap().entries.map(
                        (entry) => Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          color: colors.surfaceContainerLow,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colors.primaryContainer,
                              child: Text(
                                entry.value.name[0],
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                            ),
                            title: Text(
                              entry.value.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              '${entry.value.email} • ${entry.value.vehicles} vehicle(s)',
                            ),
                            trailing: Switch(
                              value: entry.value.isActive,
                              onChanged: (value) => setState(() {
                                _users[entry.key] =
                                    entry.value.copyWith(isActive: value);
                              }),
                            ),
                          ),
                        ),
                      ),
                if (_section == _AdminSection.bookings)
                  ..._bookings.asMap().entries.map(
                        (entry) => Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          color: colors.surfaceContainerLow,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colors.primaryContainer,
                              child: Icon(
                                Icons.build_outlined,
                                size: 20,
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            title: Text(
                              '${entry.value.service} (${entry.value.id})',
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              '${entry.value.customer} • ${entry.value.center}',
                            ),
                            trailing: DropdownButton<String>(
                              value: entry.value.status,
                              underline: const SizedBox.shrink(),
                              items: const [
                                DropdownMenuItem(
                                  value: 'Pending',
                                  child: Text('Pending'),
                                ),
                                DropdownMenuItem(
                                  value: 'In Progress',
                                  child: Text('In Progress'),
                                ),
                                DropdownMenuItem(
                                  value: 'Completed',
                                  child: Text('Completed'),
                                ),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() {
                                    _bookings[entry.key] =
                                        entry.value.copyWith(status: value);
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                if (_section == _AdminSection.centers)
                  ..._centers.asMap().entries.map(
                        (entry) => Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          color: colors.surfaceContainerLow,
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colors.primaryContainer,
                              child: Icon(
                                Icons.location_on_outlined,
                                size: 20,
                                color: colors.onPrimaryContainer,
                              ),
                            ),
                            title: Text(
                              entry.value.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            subtitle: Text(
                              '${entry.value.area} • ${entry.value.phone}',
                            ),
                            trailing: Switch(
                              value: entry.value.isOpen,
                              onChanged: (value) => setState(() {
                                _centers[entry.key] =
                                    entry.value.copyWith(isOpen: value);
                              }),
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
