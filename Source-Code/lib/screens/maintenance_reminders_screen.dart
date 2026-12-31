import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class MaintenanceReminder {
  const MaintenanceReminder({
    required this.id,
    required this.title,
    required this.vehicleLabel,
    required this.dueText,
    required this.priority,
    this.enabled = true,
  });

  final String id;
  final String title;
  final String vehicleLabel;
  final String dueText;
  final String priority;
  final bool enabled;

  MaintenanceReminder copyWith({bool? enabled}) => MaintenanceReminder(
        id: id,
        title: title,
        vehicleLabel: vehicleLabel,
        dueText: dueText,
        priority: priority,
        enabled: enabled ?? this.enabled,
      );
}

class MaintenanceRemindersScreen extends StatefulWidget {
  const MaintenanceRemindersScreen({super.key});

  @override
  State<MaintenanceRemindersScreen> createState() =>
      _MaintenanceRemindersScreenState();
}

class _MaintenanceRemindersScreenState
    extends State<MaintenanceRemindersScreen> {
  final List<MaintenanceReminder> _reminders = [
    const MaintenanceReminder(
      id: 'rem-1',
      title: 'Periodic Service Due',
      vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
      dueText: 'Due 15 Jan 2027 (in 15 days)',
      priority: 'High',
    ),
    const MaintenanceReminder(
      id: 'rem-2',
      title: 'Engine Oil Change',
      vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
      dueText: 'Due at 25,000 km (420 km left)',
      priority: 'Medium',
    ),
    const MaintenanceReminder(
      id: 'rem-3',
      title: 'Insurance Renewal',
      vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
      dueText: 'Expires 11 Mar 2027',
      priority: 'Medium',
    ),
    const MaintenanceReminder(
      id: 'rem-4',
      title: 'PUC Emission Check',
      vehicleLabel: 'Honda City ZX • TN 37 AB 1234',
      dueText: 'Valid until 30 Jun 2027',
      priority: 'Low',
      enabled: false,
    ),
  ];

  void _toggleReminder(String id, bool value) {
    setState(() {
      final idx = _reminders.indexWhere((r) => r.id == id);
      if (idx != -1) {
        _reminders[idx] = _reminders[idx].copyWith(enabled: value);
      }
    });
  }

  void _sendReminderNow(MaintenanceReminder reminder) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder sent: ${reminder.title} (${reminder.dueText})'),
      ),
    );
  }

  void _sendAllActive() {
    final activeCount = _reminders.where((r) => r.enabled).length;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          activeCount == 0
              ? 'No active reminders to send.'
              : 'Sent $activeCount active maintenance reminder(s).',
        ),
      ),
    );
  }

  Color _priorityColor(ColorScheme colors, String priority) =>
      switch (priority) {
        'High' => colors.error,
        'Medium' => colors.primary,
        _ => colors.secondary,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Maintenance Reminders',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Send active reminders',
            onPressed: _sendAllActive,
            icon: const Icon(Icons.notifications_active_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: 'Upcoming Reminders',
                  subtitle: 'Manage alerts for upcoming vehicle maintenance.',
                  trailing: FilledButton.tonalIcon(
                    onPressed: _sendAllActive,
                    icon: const Icon(Icons.send_outlined, size: 18),
                    label: const Text('Send all'),
                  ),
                ),
                const SizedBox(height: 20),
                if (_reminders.isEmpty)
                  const EmptyState(
                    icon: Icons.notifications_off_outlined,
                    title: 'No reminders scheduled',
                    subtitle: 'Upcoming maintenance alerts will appear here.',
                  )
                else
                  ..._reminders.map((reminder) {
                    final tint = _priorityColor(colors, reminder.priority);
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
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: tint.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    reminder.enabled
                                        ? Icons.notifications_active_outlined
                                        : Icons.notifications_off_outlined,
                                    color: tint,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        reminder.title,
                                        style: theme.textTheme.titleMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        reminder.vehicleLabel,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Switch(
                                  value: reminder.enabled,
                                  onChanged: (value) =>
                                      _toggleReminder(reminder.id, value),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    reminder.dueText,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: tint.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    reminder.priority,
                                    style: TextStyle(
                                      color: tint,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                TextButton.icon(
                                  onPressed: reminder.enabled
                                      ? () => _sendReminderNow(reminder)
                                      : null,
                                  icon: const Icon(Icons.send_outlined, size: 16),
                                  label: const Text('Notify'),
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
