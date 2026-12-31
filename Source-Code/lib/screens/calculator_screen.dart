import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, required this.onSave});

  final Future<void> Function(CalculationRecord record) onSave;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Main Roof');
  final _areaController = TextEditingController(text: '120');
  final _rainfallController = TextEditingController(text: '950');

  RoofMaterial _selectedMaterial = RoofMaterial.presets.first;

  @override
  void dispose() {
    _nameController.dispose();
    _areaController.dispose();
    _rainfallController.dispose();
    super.dispose();
  }

  double get _area => double.tryParse(_areaController.text.trim()) ?? 0;
  double get _rainfall => double.tryParse(_rainfallController.text.trim()) ?? 0;
  double get _annualLiters =>
      _area * _rainfall * _selectedMaterial.coefficient;
  double get _monthlyLiters => _annualLiters / 12;
  double get _recommendedTank => _monthlyLiters * 1.5;

  Future<void> _saveCalculation() async {
    if (!_formKey.currentState!.validate()) return;

    final record = CalculationRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      roofName: _nameController.text.trim(),
      areaSqM: _area,
      rainfallMm: _rainfall,
      runoffCoefficient: _selectedMaterial.coefficient,
      roofType: _selectedMaterial.label,
      annualLiters: _annualLiters,
      monthlyLiters: _monthlyLiters,
      recommendedTankLiters: _recommendedTank,
      createdAt: DateTime.now(),
    );

    await widget.onSave(record);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Calculation saved to history')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = !Breakpoints.isMobile(context);

    final formCard = Card(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Roof Parameters',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Roof / Building Name',
                  prefixIcon: Icon(Icons.home_work_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a name'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _areaController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Catchment Area (m²)',
                  prefixIcon: Icon(Icons.square_foot),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final parsed = double.tryParse(value?.trim() ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a valid area greater than 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _rainfallController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Average Annual Rainfall (mm)',
                  prefixIcon: Icon(Icons.cloudy_snowing),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final parsed = double.tryParse(value?.trim() ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a valid rainfall value';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<RoofMaterial>(
                initialValue: _selectedMaterial,
                decoration: const InputDecoration(
                  labelText: 'Roof Material',
                  prefixIcon: Icon(Icons.roofing),
                  border: OutlineInputBorder(),
                ),
                items: RoofMaterial.presets
                    .map(
                      (material) => DropdownMenuItem(
                        value: material,
                        child: Text(
                          '${material.label} (${material.coefficient.toStringAsFixed(2)})',
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedMaterial = value);
                  }
                },
              ),
              const SizedBox(height: 8),
              Text(
                _selectedMaterial.description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saveCalculation,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save estimate to history'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final resultsPanel = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MetricCard(
          label: 'Estimated Annual Yield',
          value: _formatLiters(_annualLiters),
          icon: Icons.water_drop,
          subtitle: 'Area × Rainfall × ${_selectedMaterial.coefficient}',
        ),
        const SizedBox(height: 12),
        MetricCard(
          label: 'Average Monthly Yield',
          value: _formatLiters(_monthlyLiters),
          icon: Icons.calendar_month_outlined,
          subtitle: 'Expected monthly supply',
        ),
        const SizedBox(height: 12),
        MetricCard(
          label: 'Recommended Tank Size',
          value: _formatLiters(_recommendedTank),
          icon: Icons.storage_outlined,
          subtitle: 'Includes 1.5× monthly buffer capacity',
        ),
      ],
    );

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'Rainwater Calculator',
                subtitle: 'Live preview updates as you adjust roof inputs.',
              ),
              const SizedBox(height: 20),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: formCard),
                    const SizedBox(width: 20),
                    Expanded(flex: 5, child: resultsPanel),
                  ],
                )
              else ...[
                formCard,
                const SizedBox(height: 16),
                resultsPanel,
              ],
            ],
          ),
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
