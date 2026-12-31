import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

enum PaymentMethod {
  upi('UPI', Icons.qr_code_2_outlined),
  card('Credit / Debit Card', Icons.credit_card_outlined),
  netBanking('Net Banking', Icons.account_balance_outlined),
  payAtCenter('Pay at Service Center', Icons.storefront_outlined);

  const PaymentMethod(this.label, this.icon);

  final String label;
  final IconData icon;
}

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({
    super.key,
    this.bookingId = 'BK-2041',
    this.serviceTitle = 'Periodic Maintenance',
    this.subtotal = 3499,
    this.onPaymentSuccess,
  });

  final String bookingId;
  final String serviceTitle;
  final int subtotal;
  final VoidCallback? onPaymentSuccess;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _upiController = TextEditingController();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  PaymentMethod _method = PaymentMethod.upi;
  bool _isProcessing = false;

  int get _tax => (widget.subtotal * 0.18).round();
  int get _total => widget.subtotal + _tax;

  @override
  void dispose() {
    _upiController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  Future<void> _pay() async {
    if (_method == PaymentMethod.upi || _method == PaymentMethod.card) {
      if (!_formKey.currentState!.validate()) return;
    }

    setState(() => _isProcessing = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() => _isProcessing = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _method == PaymentMethod.payAtCenter
              ? 'Booking ${widget.bookingId} confirmed. Pay ₹$_total at center.'
              : 'Payment of ₹$_total successful for ${widget.bookingId}.',
        ),
      ),
    );
    widget.onPaymentSuccess?.call();
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isWide = !Breakpoints.isMobile(context);

    final methodCard = Card(
      color: colors.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Payment Method',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              RadioGroup<PaymentMethod>(
                groupValue: _method,
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _method = value);
                  }
                },
                child: Column(
                  children: PaymentMethod.values
                      .map(
                        (method) => RadioListTile<PaymentMethod>(
                          value: method,
                          secondary: Icon(method.icon, color: colors.primary),
                          title: Text(
                            method.label,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                      )
                      .toList(),
                ),
              ),
              if (_method == PaymentMethod.upi) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _upiController,
                  decoration: const InputDecoration(
                    labelText: 'UPI ID',
                    hintText: 'name@upi',
                    prefixIcon: Icon(Icons.alternate_email),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (!text.contains('@')) {
                      return 'Enter a valid UPI ID';
                    }
                    return null;
                  },
                ),
              ],
              if (_method == PaymentMethod.card) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _cardNumberController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Card Number',
                    hintText: '1234 5678 9012 3456',
                    prefixIcon: Icon(Icons.credit_card),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final digits =
                        (value ?? '').replaceAll(RegExp(r'\D'), '');
                    if (digits.length < 12) {
                      return 'Enter a valid card number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _expiryController,
                        decoration: const InputDecoration(
                          labelText: 'Expiry (MM/YY)',
                          hintText: '08/28',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.trim().length < 4
                                ? 'Required'
                                : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _cvvController,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'CVV',
                          hintText: '123',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) =>
                            value == null || value.trim().length < 3
                                ? 'Required'
                                : null,
                      ),
                    ),
                  ],
                ),
              ],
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
              'Payment Summary',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            _AmountRow(label: 'Booking ID', value: widget.bookingId),
            _AmountRow(label: 'Service', value: widget.serviceTitle),
            const Divider(height: 24),
            _AmountRow(label: 'Subtotal', value: '₹${widget.subtotal}'),
            _AmountRow(label: 'GST (18%)', value: '₹$_tax'),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Payable',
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
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _isProcessing ? null : _pay,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: _isProcessing
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.lock_outline),
              label: Text(
                _method == PaymentMethod.payAtCenter
                    ? 'Confirm Booking'
                    : 'Pay ₹$_total',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 14,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 6),
                Text(
                  'Secured payment checkout',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Payment',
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
                  title: 'Complete Payment',
                  subtitle: 'Choose your preferred payment method for the booking.',
                ),
                const SizedBox(height: 20),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 6, child: methodCard),
                      const SizedBox(width: 20),
                      Expanded(flex: 4, child: summaryCard),
                    ],
                  )
                else ...[
                  methodCard,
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

class _AmountRow extends StatelessWidget {
  const _AmountRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: colors.onSurfaceVariant)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
