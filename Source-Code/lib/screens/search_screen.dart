import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'book_service_screen.dart';

enum SearchItemType { service, center }

class SearchableItem {
  const SearchableItem({
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.type,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String meta;
  final SearchItemType type;
  final IconData icon;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  static const _allItems = [
    SearchableItem(
      title: 'Washing',
      subtitle: 'Exterior foam wash, underbody rinse, and interior vacuum.',
      meta: '₹499 • 45 min',
      type: SearchItemType.service,
      icon: Icons.local_car_wash_outlined,
    ),
    SearchableItem(
      title: 'Repair',
      subtitle: 'Diagnostics, brake, clutch, suspension, and electrical fixes.',
      meta: '₹1,499+ • 2–4 hrs',
      type: SearchItemType.service,
      icon: Icons.home_repair_service_outlined,
    ),
    SearchableItem(
      title: 'Periodic Maintenance',
      subtitle: 'Complete servicing with 40-point safety inspection.',
      meta: '₹3,499 • 3 hrs',
      type: SearchItemType.service,
      icon: Icons.build_outlined,
    ),
    SearchableItem(
      title: 'Oil Change',
      subtitle: 'Synthetic oil refill and new oil filter installation.',
      meta: '₹1,299 • 1 hr',
      type: SearchItemType.service,
      icon: Icons.oil_barrel_outlined,
    ),
    SearchableItem(
      title: 'City Auto Service Hub',
      subtitle: '42 Avinashi Road, Peelamedu, Coimbatore',
      meta: '1.8 km • 4.8 ★',
      type: SearchItemType.center,
      icon: Icons.location_on_outlined,
    ),
    SearchableItem(
      title: 'Express Tire & Care',
      subtitle: '118 Mettupalayam Road, RS Puram, Coimbatore',
      meta: '3.2 km • 4.6 ★',
      type: SearchItemType.center,
      icon: Icons.location_on_outlined,
    ),
    SearchableItem(
      title: 'Metro Motors Authorized Center',
      subtitle: '75 Trichy Road, Singanallur, Coimbatore',
      meta: '4.5 km • 4.7 ★',
      type: SearchItemType.center,
      icon: Icons.location_on_outlined,
    ),
    SearchableItem(
      title: 'Highway Quick Service',
      subtitle: '12 Bypass Road, Gandhipuram, Coimbatore',
      meta: '5.1 km • 4.5 ★',
      type: SearchItemType.center,
      icon: Icons.location_on_outlined,
    ),
  ];

  final _searchController = TextEditingController();
  SearchItemType? _selectedType;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filtered = _allItems.where((item) {
      if (_selectedType != null && item.type != _selectedType) {
        return false;
      }
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search',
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
                  title: 'Search Services & Centers',
                  subtitle: 'Find maintenance packages or nearby workshops.',
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value.trim()),
                  decoration: InputDecoration(
                    hintText: 'Search e.g. Oil Change, Peelamedu...',
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            tooltip: 'Clear search',
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                            icon: const Icon(Icons.clear),
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedType == null,
                      onSelected: (_) => setState(() => _selectedType = null),
                    ),
                    FilterChip(
                      label: const Text('Services'),
                      selected: _selectedType == SearchItemType.service,
                      onSelected: (_) => setState(
                        () => _selectedType = SearchItemType.service,
                      ),
                    ),
                    FilterChip(
                      label: const Text('Service Centers'),
                      selected: _selectedType == SearchItemType.center,
                      onSelected: (_) => setState(
                        () => _selectedType = SearchItemType.center,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const EmptyState(
                    icon: Icons.search_off,
                    title: 'No matching results',
                    subtitle: 'Try another keyword or clear your filters.',
                  )
                else
                  ...filtered.map(
                    (item) => Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      color: colors.surfaceContainerLow,
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colors.primaryContainer,
                          child: Icon(
                            item.icon,
                            size: 20,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        title: Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text('${item.subtitle}\n${item.meta}'),
                        isThreeLine: true,
                        trailing: FilledButton.tonal(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => const BookServiceScreen(),
                              ),
                            );
                          },
                          child: const Text('Book'),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
