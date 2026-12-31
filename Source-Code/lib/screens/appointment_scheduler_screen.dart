import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class ScheduledSlot {
  const ScheduledSlot({
    required this.date,
    required this.timeSlot,
  });

  final DateTime date;
  final String timeSlot;
}

class AppointmentSchedulerScreen extends StatefulWidget {
  const AppointmentSchedulerScreen({super.key, this.onSchedule});

  final ValueChanged<ScheduledSlot>? onSchedule;

  @override
  State<AppointmentSchedulerScreen> createState() =>
      _AppointmentSchedulerScreenState();
}

class _AppointmentSchedulerScreenState
    extends State<AppointmentSchedulerScreen> {
  static const _slotGroups = [
    ('Morning', ['09:00 AM', '10:00 AM', '11:00 AM']),
    ('Afternoon', ['12:30 PM', '02:00 PM', '03:30 PM']),
    ('Evening', ['05:00 PM', '06:00 PM', '07:00 PM']),
  ];

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String _selectedTime = '10:00 AM';

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}';
  }

  void _confirm() {
    final slot = ScheduledSlot(date: _selectedDate, timeSlot: _selectedTime);
    widget.onSchedule?.call(slot);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Appointment scheduled for ${_formatDate(slot.date)} at ${slot.timeSlot}',
        ),
      ),
    );
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(slot);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final now = DateTime.now();
    final isWide = !Breakpoints.isMobile(context);

    final calendarCard = Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Date',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            CalendarDatePicker(
              initialDate: _selectedDate,
              firstDate: now,
              lastDate: now.add(const Duration(days: 90)),
              onDateChanged: (date) => setState(() => _selectedDate = date),
            ),
          ],
        ),
      ),
    );

    final timeCard = Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Time Slot',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            ..._slotGroups.map(
              (group) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.$1,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: group.$2
                          .map(
                            (slot) => ChoiceChip(
                              label: Text(slot),
                              selected: _selectedTime == slot,
                              onSelected: (_) =>
                                  setState(() => _selectedTime = slot),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 24),
            Row(
              children: [
                Icon(Icons.event_available, color: colors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${_formatDate(_selectedDate)} • $_selectedTime',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _confirm,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'Confirm Date & Time',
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
          'Schedule Appointment',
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
                  title: 'Pick Service Date & Time',
                  subtitle: 'Choose a convenient slot for your vehicle service.',
                ),
                const SizedBox(height: 20),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: calendarCard),
                      const SizedBox(width: 20),
                      Expanded(flex: 5, child: timeCard),
                    ],
                  )
                else ...[
                  calendarCard,
                  const SizedBox(height: 16),
                  timeCard,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
