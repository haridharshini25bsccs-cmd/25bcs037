import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    required this.records,
    required this.isLoading,
    required this.onDelete,
    required this.onNewCalculation,
  });

  final List<CalculationRecord> records;
  final bool isLoading;
  final Future<void> Function(String id) onDelete;
  final VoidCallback onNewCalculation;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final filtered = widget.records.where((item) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return item.roofName.toLowerCase().contains(q) ||
          item.roofType.toLowerCase().contains(q);
    }).toList();

    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Saved History',
              subtitle: '${widget.records.length} stored estimate(s)',
              trailing: FilledButton.icon(
                onPressed: widget.onNewCalculation,
                icon: const Icon(Icons.add),
                label: const Text('New'),
              ),
            ),
            const SizedBox(height: 16),
            if (widget.records.isNotEmpty)
              TextField(
                onChanged: (value) => setState(() => _query = value.trim()),
                decoration: const InputDecoration(
                  hintText: 'Search by roof name or material...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            const SizedBox(height: 16),
            Expanded(
              child: widget.records.isEmpty
                  ? EmptyState(
                      icon: Icons.history_toggle_off,
                      title: 'No estimates yet',
                      subtitle:
                          'Run a rainwater calculation and save it to compare roof configurations here.',
                      actionLabel: 'Start calculation',
                      onAction: widget.onNewCalculation,
                    )
                  : filtered.isEmpty
                      ? const EmptyState(
                          icon: Icons.search_off,
                          title: 'No matching results',
                          subtitle: 'Try a different roof name or material.',
                        )
                      : ListView.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final record = filtered[index];
                            return Card(
                              color: colors.surfaceContainerLow,
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: colors.primaryContainer,
                                  child: Icon(
                                    Icons.water_drop_outlined,
                                    color: colors.onPrimaryContainer,
                                  ),
                                ),
                                title: Text(
                                  record.roofName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                subtitle: Text(
                                  '${record.roofType} • ${record.areaSqM.toStringAsFixed(0)} m² • '
                                  'Tank: ${_formatLiters(record.recommendedTankLiters)}',
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '${_formatLiters(record.annualLiters)}/yr',
                                      style: TextStyle(
                                        color: colors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    IconButton(
                                      tooltip: 'Delete estimate',
                                      onPressed: () =>
                                          widget.onDelete(record.id),
                                      icon: const Icon(Icons.delete_outline),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatLiters(double liters) {
    if (liters >= 1000) {
      return '${(liters / 1000).toStringAsFixed(1)} kL';
    }
    return '${liters.toStringAsFixed(0)} L';
  }
}
