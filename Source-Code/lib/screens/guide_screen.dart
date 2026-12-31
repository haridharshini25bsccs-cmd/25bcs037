import 'package:material_ui/material_ui.dart';

import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const _topics = [
    (
      icon: Icons.filter_alt_outlined,
      title: 'First-Flush Diverter',
      body:
          'Discard the first 1–2 mm of rainfall after dry spells so dust, leaves, and debris stay out of your storage tank.',
    ),
    (
      icon: Icons.layers_outlined,
      title: 'Multi-Stage Filtration',
      body:
          'Use a coarse leaf screen at the gutter, a fine mesh before the tank inlet, and a sediment filter before domestic use.',
    ),
    (
      icon: Icons.storage_outlined,
      title: 'Tank Sizing Rule',
      body:
          'Aim for 1.5× your average monthly harvest so you can bridge brief dry periods without wasting peak monsoon runoff.',
    ),
    (
      icon: Icons.cleaning_services_outlined,
      title: 'Routine Maintenance',
      body:
          'Inspect gutters before each rainy season, keep tank lids sealed against mosquitoes, and drain accumulated silt yearly.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        child: ResponsiveContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'Harvesting Guide',
                subtitle: 'Practical best practices for clean, safe storage.',
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 700 ? 2 : 1;
                  final width =
                      (constraints.maxWidth - (columns - 1) * 16) / columns;

                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: _topics
                        .map(
                          (topic) => SizedBox(
                            width: width,
                            child: Card(
                              color: colors.surfaceContainerLow,
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: colors.primaryContainer,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        topic.icon,
                                        color: colors.onPrimaryContainer,
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      topic.title,
                                      style:
                                          theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      topic.body,
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        color: colors.onSurfaceVariant,
                                        height: 1.45,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
