import 'package:material_ui/material_ui.dart';

import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class VehicleInfo {
  const VehicleInfo({
    required this.name,
    required this.registrationNumber,
    required this.year,
    required this.fuelType,
    required this.odometerKm,
    required this.nextServiceDue,
  });

  final String name;
  final String registrationNumber;
  final int year;
  final String fuelType;
  final int odometerKm;
  final String nextServiceDue;
}

class ServiceItem {
  const ServiceItem({
    required this.title,
    required this.description,
    required this.price,
    required this.duration,
    required this.icon,
    required this.status,
  });

  final String title;
  final String description;
  final String price;
  final String duration;
  final IconData icon;
  final String status;
}

class AppointmentItem {
  const AppointmentItem({
    required this.serviceTitle,
    required this.date,
    required this.time,
    required this.serviceCenter,
    required this.status,
  });

  final String serviceTitle;
  final String date;
  final String time;
  final String serviceCenter;
  final String status;
}

class VehicleOverviewScreen extends StatelessWidget {
  const VehicleOverviewScreen({
    super.key,
    this.vehicle = const VehicleInfo(
      name: 'Honda City ZX',
      registrationNumber: 'TN 37 AB 1234',
      year: 2023,
      fuelType: 'Petrol',
      odometerKm: 24580,
      nextServiceDue: '15 Jan 2027',
    ),
    this.services = const [
      ServiceItem(
        title: 'Periodic Maintenance',
        description: 'Engine oil, oil filter, air filter, and multi-point check.',
        price: '₹3,499',
        duration: '2 hrs',
        icon: Icons.build_outlined,
        status: 'Recommended',
      ),
      ServiceItem(
        title: 'Brake Inspection',
        description: 'Front and rear pad thickness, rotor wear, and fluid check.',
        price: '₹1,299',
        duration: '1 hr',
        icon: Icons.disc_full_outlined,
        status: 'Available',
      ),
      ServiceItem(
        title: 'Wheel Alignment & Balancing',
        description: 'Four-wheel laser alignment and tire rotation.',
        price: '₹999',
        duration: '45 min',
        icon: Icons.tire_repair_outlined,
        status: 'Available',
      ),
      ServiceItem(
        title: 'AC & Cabin Filter',
        description: 'Cooling performance check, gas top-up, and filter cleaning.',
        price: '₹1,599',
        duration: '1.5 hrs',
        icon: Icons.ac_unit_outlined,
        status: 'Available',
      ),
    ],
    this.appointments = const [
      AppointmentItem(
        serviceTitle: 'Periodic Maintenance',
        date: '15 Jan 2027',
        time: '10:30 AM',
        serviceCenter: 'City Auto Service Hub',
        status: 'Confirmed',
      ),
      AppointmentItem(
        serviceTitle: 'Wheel Alignment & Balancing',
        date: '02 Feb 2027',
        time: '02:00 PM',
        serviceCenter: 'Express Tire & Care',
        status: 'Scheduled',
      ),
    ],
  });

  final VehicleInfo vehicle;
  final List<ServiceItem> services;
  final List<AppointmentItem> appointments;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vehicle Overview',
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
                  title: 'Vehicle Details',
                  subtitle: 'Current profile and service status.',
                ),
                const SizedBox(height: 16),
                Card(
                  color: colors.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            Icons.directions_car_outlined,
                            size: 36,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              vehicle.name,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${vehicle.registrationNumber} • ${vehicle.year} • ${vehicle.fuelType}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900
                        ? 3
                        : constraints.maxWidth >= 540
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
                            label: 'Odometer',
                            value: '${vehicle.odometerKm} km',
                            icon: Icons.speed_outlined,
                            subtitle: 'Last updated today',
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Next Service Due',
                            value: vehicle.nextServiceDue,
                            icon: Icons.event_available_outlined,
                            subtitle: 'Scheduled maintenance',
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Appointments',
                            value: '${appointments.length}',
                            icon: Icons.calendar_today_outlined,
                            subtitle: 'Upcoming bookings',
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 28),
                const SectionHeader(
                  title: 'Services',
                  subtitle: 'Recommended and available maintenance packages.',
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 760 ? 2 : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 16) / columns;

                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: services
                          .map(
                            (service) => SizedBox(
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
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: colors.primaryContainer,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Icon(
                                              service.icon,
                                              size: 20,
                                              color: colors.onPrimaryContainer,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              service.title,
                                              style: theme
                                                  .textTheme.titleMedium
                                                  ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          Chip(
                                            label: Text(service.status),
                                            visualDensity:
                                                VisualDensity.compact,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        service.description,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            service.price,
                                            style: theme.textTheme.titleSmall
                                                ?.copyWith(
                                              color: colors.primary,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                          Text(
                                            'Est. ${service.duration}',
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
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
                          )
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 28),
                const SectionHeader(
                  title: 'Upcoming Appointments',
                  subtitle: 'Your confirmed and scheduled service visits.',
                ),
                const SizedBox(height: 12),
                ...appointments.map(
                  (appointment) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    color: colors.surfaceContainerLow,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colors.primaryContainer,
                        child: Icon(
                          Icons.event_note_outlined,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      title: Text(
                        appointment.serviceTitle,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        '${appointment.date} at ${appointment.time} • ${appointment.serviceCenter}',
                      ),
                      trailing: Chip(
                        label: Text(appointment.status),
                        visualDensity: VisualDensity.compact,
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
