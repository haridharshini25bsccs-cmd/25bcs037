import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

enum NotificationCategory {
  booking('Booking Updates', Icons.event_available_outlined),
  maintenance('Maintenance Alerts', Icons.build_circle_outlined);

  const NotificationCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.category,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final String timestamp;
  final NotificationCategory category;
  final bool isRead;

  AppNotification copyWith({bool? isRead}) => AppNotification(
        id: id,
        title: title,
        message: message,
        timestamp: timestamp,
        category: category,
        isRead: isRead ?? this.isRead,
      );
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  NotificationCategory? _selectedCategory;

  final List<AppNotification> _notifications = [
    const AppNotification(
      id: 'n-1',
      title: 'Service In Progress',
      message:
          'Booking BK-2041 (Periodic Maintenance) is currently being serviced at City Auto Service Hub.',
      timestamp: '10 mins ago',
      category: NotificationCategory.booking,
    ),
    const AppNotification(
      id: 'n-2',
      title: 'Oil Change Due Soon',
      message:
          'Your Honda City ZX (TN 37 AB 1234) is 420 km away from the next recommended oil change.',
      timestamp: '2 hours ago',
      category: NotificationCategory.maintenance,
    ),
    const AppNotification(
      id: 'n-3',
      title: 'Booking Confirmed',
      message:
          'Wheel Alignment & Balancing (BK-2045) is confirmed for 05 Jan 2027 at 02:00 PM.',
      timestamp: 'Yesterday',
      category: NotificationCategory.booking,
      isRead: true,
    ),
    const AppNotification(
      id: 'n-4',
      title: 'Insurance Renewal Reminder',
      message:
          'Policy with ICICI Lombard expires on 11 Mar 2027. Renew early to avoid lapse.',
      timestamp: '2 days ago',
      category: NotificationCategory.maintenance,
      isRead: true,
    ),
  ];

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n.id == id);
      if (index != -1 && !_notifications[index].isRead) {
        _notifications[index] = _notifications[index].copyWith(isRead: true);
      }
    });
  }

  void _markAllRead() {
    setState(() {
      for (var i = 0; i < _notifications.length; i++) {
        if (!_notifications[i].isRead) {
          _notifications[i] = _notifications[i].copyWith(isRead: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filtered = _selectedCategory == null
        ? _notifications
        : _notifications
            .where((n) => n.category == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Updates & Alerts',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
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
                  title: 'Notifications',
                  subtitle: _unreadCount == 0
                      ? 'You are all caught up.'
                      : '$_unreadCount unread update(s)',
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = null),
                    ),
                    ...NotificationCategory.values.map(
                      (cat) => FilterChip(
                        label: Text(cat.label),
                        selected: _selectedCategory == cat,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = cat),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const EmptyState(
                    icon: Icons.notifications_none,
                    title: 'No alerts here',
                    subtitle: 'Booking updates and maintenance alerts will appear here.',
                  )
                else
                  ...filtered.map((item) {
                    final tint = item.category == NotificationCategory.booking
                        ? colors.primary
                        : colors.tertiary;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      color: item.isRead
                          ? colors.surfaceContainerLow
                          : colors.primaryContainer.withValues(alpha: 0.35),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => _markAsRead(item.id),
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: tint.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  item.category.icon,
                                  color: tint,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.title,
                                            style: theme.textTheme.titleSmall
                                                ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                        if (!item.isRead)
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: BoxDecoration(
                                              color: colors.primary,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.message,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${item.category.label} • ${item.timestamp}',
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: colors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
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
