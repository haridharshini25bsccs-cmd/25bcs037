import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'book_service_screen.dart';

class EstimableService {
  const EstimableService({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
  });

  final String id;
  final String title;
  final String description;
  final int price;
  final IconData icon;
}

class CostEstimatorScreen extends StatefulWidget {
  const CostEstimatorScreen({super.key});

  @override
  State<CostEstimatorScreen> createState() => _CostEstimatorScreenState();
}

class _CostEstimatorScreenState extends State<CostEstimatorScreen> {
  static const _services = [
    EstimableService(
      id: 'wash',
      title: 'Washing',
      description: 'Exterior foam wash and interior vacuuming.',
      price: 499,
      icon: Icons.local_car_wash_outlined,
    ),
    EstimableService(
      id: 'oil',
      title: 'Oil Change',
      description: 'Synthetic oil refill and new oil filter.',
      price: 1299,
      icon: Icons.oil_barrel_outlined,
    ),
    EstimableService(
      id: 'service',
      title: 'Periodic Maintenance',
      description: 'Full 40-point check, filters, and fluid top-up.',
      price: 3499,
      icon: Icons.build_outlined,
    ),
    EstimableService(
      id: 'align',
      title: 'Wheel Alignment & Balancing',
      description: 'Four-wheel laser alignment and tire rotation.',
      price: 999,
      icon: Icons.tire_repair_outlined,
    ),
    EstimableService(
      id: 'brake',
      title: 'Brake Inspection',
      description: 'Brake pad, rotor, and fluid check.',
      price: 1299,
      icon: Icons.disc_full_outlined,
    ),
    EstimableService(
      id: 'ac',
      title: 'AC & Cabin Filter',
      description: 'Cooling check, gas top-up, and filter cleaning.',
      price: 1599,
      icon: Icons.ac_unit_outlined,
    ),
  ];

  final Set<String> _selectedIds = {'wash', 'oil'};

  List<EstimableService> get _selectedServices =>
      _services.where((s) => _selectedIds.contains(s.id)).toList();

  int get _subtotal =>
      _selectedServices.fold<int>(0, (sum, s) => sum + s.price);

  int get _tax => (_subtotal * 0.18).round();

  int get _total => _subtotal + _tax;

  void _toggle(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isWide = !Breakpoints.isMobile(context);

    final selectionCard = Card(
      color: colors.surfaceContainerLow,
      child: Column(
        children: [
          for (var i = 0; i < _services.length; i++) ...[
            CheckboxListTile(
              value: _selectedIds.contains(_services[i].id),
              onChanged: (_) => _toggle(_services[i].id),
              secondary: CircleAvatar(
                backgroundColor: colors.primaryContainer,
                child: Icon(
                  _services[i].icon,
                  size: 20,
                  color: colors.onPrimaryContainer,
                ),
              ),
              title: Text(
                _services[i].title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(_services[i].description),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
            ),
            if (i < _services.length - 1)
              Divider(
                height: 1,
                color: colors.outlineVariant.withValues(alpha: 0.5),
              ),
          ],
        ],
      ),
    );

    final summaryCard = Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Cost Estimate',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (_selectedIds.isNotEmpty)
                  TextButton(
                    onPressed: () => setState(_selectedIds.clear),
                    child: const Text('Clear'),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (_selectedServices.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Select one or more services to see the estimated cost.',
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
              )
            else ...[
              ..._selectedServices.map(
                (s) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(s.title)),
                      Text(
                        '₹${s.price}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Subtotal',
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  Text('₹$_subtotal'),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'GST (18%)',
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  Text('₹$_tax'),
                ],
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Estimated Total',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '₹$_total',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _selectedServices.isEmpty
                  ? null
                  : () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const BookServiceScreen(),
                        ),
                      );
                    },
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: const Icon(Icons.calendar_month_outlined),
              label: const Text(
                'Proceed to Booking',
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
          'Service Cost Estimator',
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
                  title: 'Estimate Your Cost',
                  subtitle: 'Select services to calculate subtotal, tax, and total.',
                ),
                const SizedBox(height: 20),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: selectionCard),
                      const SizedBox(width: 20),
                      Expanded(flex: 4, child: summaryCard),
                    ],
                  )
                else ...[
                  selectionCard,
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
