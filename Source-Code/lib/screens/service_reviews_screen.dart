import 'package:material_ui/material_ui.dart';

import '../widgets/metric_card.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class ServiceReview {
  const ServiceReview({
    required this.serviceTitle,
    required this.reviewerName,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String serviceTitle;
  final String reviewerName;
  final int rating;
  final String comment;
  final String date;
}

class ServiceReviewsScreen extends StatefulWidget {
  const ServiceReviewsScreen({super.key});

  @override
  State<ServiceReviewsScreen> createState() => _ServiceReviewsScreenState();
}

class _ServiceReviewsScreenState extends State<ServiceReviewsScreen> {
  static const _serviceOptions = [
    'Periodic Maintenance',
    'Washing',
    'Oil Change',
    'Repair',
    'Wheel Alignment & Balancing',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Haridharshini');
  final _commentController = TextEditingController();

  String _selectedService = _serviceOptions.first;
  int _selectedRating = 5;

  final List<ServiceReview> _reviews = [
    const ServiceReview(
      serviceTitle: 'Periodic Maintenance',
      reviewerName: 'Karthik M.',
      rating: 5,
      comment: 'Quick turnaround and very transparent about replaced parts.',
      date: '18 Dec 2026',
    ),
    const ServiceReview(
      serviceTitle: 'Washing',
      reviewerName: 'Priya S.',
      rating: 4,
      comment: 'Clean interior vacuuming and great foam wash finish.',
      date: '09 Dec 2026',
    ),
    const ServiceReview(
      serviceTitle: 'Oil Change',
      reviewerName: 'Aravind R.',
      rating: 5,
      comment: 'Done in under an hour with polite staff and clear billing.',
      date: '26 Nov 2026',
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  double get _averageRating {
    if (_reviews.isEmpty) return 0;
    final total = _reviews.fold<int>(0, (sum, r) => sum + r.rating);
    return total / _reviews.length;
  }

  void _submitReview() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final review = ServiceReview(
      serviceTitle: _selectedService,
      reviewerName: _nameController.text.trim(),
      rating: _selectedRating,
      comment: _commentController.text.trim(),
      date: '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}',
    );

    setState(() {
      _reviews.insert(0, review);
      _commentController.clear();
      _selectedRating = 5;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Thank you for your review!')),
    );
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Write a Review',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _selectedService,
                decoration: const InputDecoration(
                  labelText: 'Service',
                  prefixIcon: Icon(Icons.build_outlined),
                  border: OutlineInputBorder(),
                ),
                items: _serviceOptions
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedService = value);
                  }
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Your Name',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter your name'
                    : null,
              ),
              const SizedBox(height: 14),
              Text(
                'Rating ($_selectedRating / 5)',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: List.generate(
                  5,
                  (index) {
                    final star = index + 1;
                    return IconButton(
                      tooltip: '$star star${star == 1 ? '' : 's'}',
                      onPressed: () => setState(() => _selectedRating = star),
                      icon: Icon(
                        star <= _selectedRating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: Colors.amber.shade700,
                        size: 30,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _commentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Review',
                  hintText: 'Share your experience with this service...',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().length < 5
                        ? 'Please write at least 5 characters'
                        : null,
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: _submitReview,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.rate_review_outlined),
                label: const Text(
                  'Submit Review',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final reviewsColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 420 ? 2 : 1;
            final width =
                (constraints.maxWidth - (columns - 1) * 12) / columns;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: width,
                  child: MetricCard(
                    label: 'Average Rating',
                    value: '${_averageRating.toStringAsFixed(1)} / 5',
                    icon: Icons.star_rounded,
                    accentColor: Colors.amber.shade700,
                  ),
                ),
                SizedBox(
                  width: width,
                  child: MetricCard(
                    label: 'Total Reviews',
                    value: '${_reviews.length}',
                    icon: Icons.reviews_outlined,
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        ..._reviews.map(
          (review) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            color: colors.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          review.reviewerName,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        review.date,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      ...List.generate(
                        5,
                        (i) => Icon(
                          i < review.rating
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          size: 16,
                          color: Colors.amber.shade700,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        review.serviceTitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    review.comment,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ratings & Reviews',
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
                  title: 'Rate & Review Services',
                  subtitle: 'Share your feedback and see what others say.',
                ),
                const SizedBox(height: 20),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: formCard),
                      const SizedBox(width: 20),
                      Expanded(flex: 6, child: reviewsColumn),
                    ],
                  )
                else ...[
                  formCard,
                  const SizedBox(height: 20),
                  reviewsColumn,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
