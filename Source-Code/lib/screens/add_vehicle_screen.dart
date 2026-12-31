import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';

class NewVehicleData {
  const NewVehicleData({
    required this.brand,
    required this.model,
    required this.year,
    required this.registrationNumber,
  });

  final String brand;
  final String model;
  final int year;
  final String registrationNumber;
}

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key, this.onAddVehicle});

  final ValueChanged<NewVehicleData>? onAddVehicle;

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _regNumberController = TextEditingController();

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _regNumberController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final vehicle = NewVehicleData(
      brand: _brandController.text.trim(),
      model: _modelController.text.trim(),
      year: int.parse(_yearController.text.trim()),
      registrationNumber: _regNumberController.text.trim().toUpperCase(),
    );

    widget.onAddVehicle?.call(vehicle);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${vehicle.brand} ${vehicle.model} (${vehicle.registrationNumber})'),
      ),
    );
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(vehicle);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final maxYear = DateTime.now().year + 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Vehicle'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ResponsiveContainer(
              maxWidth: 480,
              child: Card(
                color: colors.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.directions_car_outlined,
                              size: 32,
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Add Your Car',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Enter your vehicle details to track services and appointments.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _brandController,
                          textInputAction: TextInputAction.next,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Car Brand',
                            hintText: 'e.g., Honda, Toyota, Hyundai',
                            prefixIcon: Icon(Icons.branding_watermark_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                                  ? 'Enter the car brand'
                                  : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _modelController,
                          textInputAction: TextInputAction.next,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Car Model',
                            hintText: 'e.g., City ZX, Corolla, i20',
                            prefixIcon: Icon(Icons.directions_car_filled_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                                  ? 'Enter the car model'
                                  : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _yearController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Manufacturing Year',
                            hintText: 'e.g., ${DateTime.now().year}',
                            prefixIcon: const Icon(Icons.calendar_today_outlined),
                            border: const OutlineInputBorder(),
                          ),
                          validator: (value) {
                            final year = int.tryParse(value?.trim() ?? '');
                            if (year == null || year < 1900 || year > maxYear) {
                              return 'Enter a valid year (1900–$maxYear)';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _regNumberController,
                          textInputAction: TextInputAction.done,
                          textCapitalization: TextCapitalization.characters,
                          onFieldSubmitted: (_) => _submit(),
                          decoration: const InputDecoration(
                            labelText: 'Registration Number',
                            hintText: 'e.g., TN 37 AB 1234',
                            prefixIcon: Icon(Icons.confirmation_number_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            final text = value?.trim() ?? '';
                            if (text.length < 4) {
                              return 'Enter a valid registration number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _submit,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text(
                            'Add Vehicle',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
