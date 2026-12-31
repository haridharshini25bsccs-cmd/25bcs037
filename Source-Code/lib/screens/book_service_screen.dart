import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class ServiceBooking {
  const ServiceBooking({
    required this.vehicleLabel,
    required this.serviceType,
    required this.serviceCenter,
    required this.date,
    required this.timeSlot,
    required this.estimatedPrice,
    required this.notes,
  });

  final String vehicleLabel;
  final String serviceType;
  final String serviceCenter;
  final DateTime date;
  final String timeSlot;
  final String estimatedPrice;
  final String notes;
}

class BookServiceScreen extends StatefulWidget {
  const BookServiceScreen({super.key, this.onBookService});

  final ValueChanged<ServiceBooking>? onBookService;

  @override
  State<BookServiceScreen> createState() => _BookServiceScreenState();
}

class _BookServiceScreenState extends State<BookServiceScreen> {
  static const _services = [
    ('Periodic Maintenance', '₹3,499'),
    ('Brake Inspection', '₹1,299'),
    ('Wheel Alignment & Balancing', '₹999'),
    ('AC & Cabin Filter', '₹1,599'),
    ('Battery & Electrical Check', '₹799'),
  ];

  static const _centers = [
    'City Auto Service Hub',
    'Express Tire & Care',
    'Metro Motors Authorized Center',
    'Highway Quick Service',
  ];

  static const _timeSlots = [
    '09:30 AM',
    '11:00 AM',
    '01:30 PM',
    '03:30 PM',
    '05:00 PM',
  ];

  final _formKey = GlobalKey<FormState>();
  final _vehicleController = TextEditingController(
    text: 'Honda City ZX (TN 37 AB 1234)',
  );
  final _notesController = TextEditingController();

  (String, String) _selectedService = _services.first;
  String _selectedCenter = _centers.first;
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 2));
  String _selectedTimeSlot = _timeSlots.first;

  @override
  void dispose() {
    _vehicleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now,
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _confirmBooking() {
    if (!_formKey.currentState!.validate()) return;

    final booking = ServiceBooking(
      vehicleLabel: _vehicleController.text.trim(),
      serviceType: _selectedService.$1,
      serviceCenter: _selectedCenter,
      date: _selectedDate,
      timeSlot: _selectedTimeSlot,
      estimatedPrice: _selectedService.$2,
      notes: _notesController.text.trim(),
    );

    widget.onBookService?.call(booking);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Booked ${booking.serviceType} on ${_formatDate(booking.date)} at ${booking.timeSlot}',
        ),
      ),
    );
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(booking);
    }
  }

  String _formatDate(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d/$m/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isWide = !Breakpoints.isMobile(context);

    final formCard = Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Service Details',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _vehicleController,
                decoration: const InputDecoration(
                  labelText: 'Vehicle',
                  prefixIcon: Icon(Icons.directions_car_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter your vehicle details'
                    : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<(String, String)>(
                initialValue: _selectedService,
                decoration: const InputDecoration(
                  labelText: 'Service Package',
                  prefixIcon: Icon(Icons.build_outlined),
                  border: OutlineInputBorder(),
                ),
                items: _services
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text('${s.$1} (${s.$2})'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedService = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedCenter,
                decoration: const InputDecoration(
                  labelText: 'Service Center',
                  prefixIcon: Icon(Icons.location_on_outlined),
                  border: OutlineInputBorder(),
                ),
                items: _centers
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedCenter = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(8),
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Preferred Date',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                    border: OutlineInputBorder(),
                  ),
                  child: Text(_formatDate(_selectedDate)),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Preferred Time Slot',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _timeSlots
                    .map(
                      (slot) => ChoiceChip(
                        label: Text(slot),
                        selected: _selectedTimeSlot == slot,
                        onSelected: (_) =>
                            setState(() => _selectedTimeSlot = slot),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'Any specific issue or request...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final summaryCard = Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Booking Summary',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _SummaryRow(label: 'Service', value: _selectedService.$1),
            _SummaryRow(label: 'Center', value: _selectedCenter),
            _SummaryRow(label: 'Date', value: _formatDate(_selectedDate)),
            _SummaryRow(label: 'Time', value: _selectedTimeSlot),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Estimated Total',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  _selectedService.$2,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _confirmBooking,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'Confirm Booking',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Book Service',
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
                  title: 'Schedule Maintenance',
                  subtitle: 'Pick a service package, center, date, and time slot.',
                ),
                const SizedBox(height: 20),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: formCard),
                      const SizedBox(width: 20),
                      Expanded(flex: 4, child: summaryCard),
                    ],
                  )
                else ...[
                  formCard,
                  const SizedBox(height: 16),
                  summaryCard,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
