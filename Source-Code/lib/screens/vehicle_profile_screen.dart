import 'package:material_ui/material_ui.dart';

import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class CompleteVehicleProfile {
  const CompleteVehicleProfile({
    required this.brand,
    required this.model,
    required this.year,
    required this.registrationNumber,
    required this.fuelType,
    required this.transmission,
    required this.color,
    required this.odometerKm,
    required this.vin,
    required this.engineNumber,
    required this.ownerName,
    required this.purchaseDate,
    required this.nextServiceDue,
    required this.insuranceProvider,
    required this.policyNumber,
    required this.insuranceExpiry,
    required this.pucExpiry,
  });

  final String brand;
  final String model;
  final int year;
  final String registrationNumber;
  final String fuelType;
  final String transmission;
  final String color;
  final int odometerKm;
  final String vin;
  final String engineNumber;
  final String ownerName;
  final String purchaseDate;
  final String nextServiceDue;
  final String insuranceProvider;
  final String policyNumber;
  final String insuranceExpiry;
  final String pucExpiry;
}

class VehicleProfileScreen extends StatelessWidget {
  const VehicleProfileScreen({
    super.key,
    this.profile = const CompleteVehicleProfile(
      brand: 'Honda',
      model: 'City ZX',
      year: 2023,
      registrationNumber: 'TN 37 AB 1234',
      fuelType: 'Petrol',
      transmission: 'CVT Automatic',
      color: 'Platinum White Pearl',
      odometerKm: 24580,
      vin: 'MAKGM6686PN123456',
      engineNumber: 'L15Z11234567',
      ownerName: 'Haridharshini',
      purchaseDate: '12 Mar 2023',
      nextServiceDue: '15 Jan 2027',
      insuranceProvider: 'ICICI Lombard',
      policyNumber: '3001/234567890/00/000',
      insuranceExpiry: '11 Mar 2027',
      pucExpiry: '30 Jun 2027',
    ),
  });

  final CompleteVehicleProfile profile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vehicle Profile',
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
                    gradient: LinearGradient(
                      colors: [colors.primary, colors.tertiary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Wrap(
                    spacing: 18,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.directions_car,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${profile.brand} ${profile.model}',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${profile.registrationNumber} • ${profile.year} • ${profile.color}',
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900
                        ? 4
                        : constraints.maxWidth >= 540
                            ? 2
                            : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 14) / columns;

                    return Wrap(
                      spacing: 14,
                      runSpacing: 14,
                      children: [
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Odometer',
                            value: '${profile.odometerKm} km',
                            icon: Icons.speed_outlined,
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Fuel Type',
                            value: profile.fuelType,
                            icon: Icons.local_gas_station_outlined,
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Transmission',
                            value: profile.transmission,
                            icon: Icons.settings_outlined,
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: MetricCard(
                            label: 'Next Service',
                            value: profile.nextServiceDue,
                            icon: Icons.event_available_outlined,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 28),
                const SectionHeader(
                  title: 'Specifications & Ownership',
                  subtitle: 'Registration, identification, and owner details.',
                ),
                const SizedBox(height: 12),
                _DetailCard(
                  rows: [
                    ('Owner Name', profile.ownerName),
                    ('Purchase Date', profile.purchaseDate),
                    ('Registration No.', profile.registrationNumber),
                    ('VIN / Chassis No.', profile.vin),
                    ('Engine Number', profile.engineNumber),
                    ('Exterior Color', profile.color),
                  ],
                ),
                const SizedBox(height: 24),
                const SectionHeader(
                  title: 'Insurance & Compliance',
                  subtitle: 'Active policy and emission certificate dates.',
                ),
                const SizedBox(height: 12),
                _DetailCard(
                  rows: [
                    ('Insurance Provider', profile.insuranceProvider),
                    ('Policy Number', profile.policyNumber),
                    ('Insurance Expiry', profile.insuranceExpiry),
                    ('PUC Valid Until', profile.pucExpiry),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.rows});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        rows[i].$1,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        rows[i].$2,
                        textAlign: TextAlign.end,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (i < rows.length - 1)
                Divider(
                  height: 1,
                  color: colors.outlineVariant.withValues(alpha: 0.5),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
