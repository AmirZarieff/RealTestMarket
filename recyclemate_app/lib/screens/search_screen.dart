import 'package:flutter/material.dart';
import '../models/recyclable_item.dart';
import '../services/item_search_service.dart';

/// Manual Search Screen - Users can search for items and get recycling info
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ItemSearchService _searchService = ItemSearchService();
  final TextEditingController _searchController = TextEditingController();
  List<RecyclableItem> _searchResults = [];
  bool _isLoading = false;
  String? _selectedCategory;
  final List<String> _categories = [
    'Plastic',
    'Glass',
    'Paper',
    'Metal',
    'Food Packaging',
    'E-Waste',
  ];

  void _performSearch(String query) async {
    if (query.isEmpty && _selectedCategory == null) {
      setState(() => _searchResults = []);
      return;
    }

    setState(() => _isLoading = true);

    final results = await _searchService.advancedSearch(
      nameQuery: query,
      category: _selectedCategory?.toLowerCase(),
    );

    setState(() {
      _searchResults = results;
      _isLoading = false;
    });
  }

  Future<void> _seedSampleData() async {
    setState(() => _isLoading = true);
    final created = await _searchService.seedSampleData();
    if (!mounted) {
      return;
    }

    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          created
              ? 'Sample items added to Firestore.'
              : 'Sample data already exists.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Items'),
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Seed sample data',
            icon: const Icon(Icons.cloud_upload),
            onPressed: _seedSampleData,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: _performSearch,
              decoration: InputDecoration(
                hintText: 'Search by item name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchResults = []);
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = selected ? category : null;
                        _performSearch(_searchController.text);
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _searchResults.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No items found',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try searching with different keywords',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final item = _searchResults[index];
                      return _ItemCard(item: item);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class _ItemCard extends StatelessWidget {
  final RecyclableItem item;

  const _ItemCard({required this.item});

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'plastic':
        return Colors.blue;
      case 'glass':
        return Colors.cyan;
      case 'paper':
        return Colors.brown;
      case 'metal':
        return Colors.grey;
      case 'food packaging':
        return Colors.orange;
      case 'e-waste':
        return Colors.purple;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(item.name.toUpperCase()),
        subtitle: Chip(
          label: Text(item.category),
          backgroundColor: _getCategoryColor(item.category).withOpacity(0.3),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoSection('Recycling Type', item.recyclingType),
                const SizedBox(height: 12),
                _buildInfoSection(
                  'Disposal Instructions',
                  item.disposalInstructions,
                ),
                const SizedBox(height: 12),
                _buildInfoSection('Tips', item.tips),
                const SizedBox(height: 12),
                _buildInfoSection(
                  'Common Mistakes to Avoid',
                  item.commonMistakes,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(content),
      ],
    );
  }
}
