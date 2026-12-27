import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/data/mock_products.dart';
import 'package:hoho_skin/widgets/custom_search_bar.dart';
import 'package:hoho_skin/widgets/product_card.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key, this.initialCategory});
  final String? initialCategory;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late String _category = widget.initialCategory ?? 'All';
  String _query = '';
  String _sort = 'Featured';

  @override
  Widget build(BuildContext context) {
    final list = products
        .where((p) =>
            (_category == 'All' || p.category == _category) &&
            p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    switch (_sort) {
      case 'Price: low to high':
        list.sort((a, b) => a.price.compareTo(b.price));
      case 'Price: high to low':
        list.sort((a, b) => b.price.compareTo(a.price));
      case 'Top rated':
        list.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 8, 8),
        child: Row(children: [
          const Expanded(child: Text('Shop', style: AppText.display)),
          PopupMenuButton<String>(
            tooltip: 'Sort',
            icon: const Icon(Icons.swap_vert),
            initialValue: _sort,
            onSelected: (v) => setState(() => _sort = v),
            itemBuilder: (_) => [
              for (final s in ['Featured', 'Price: low to high', 'Price: high to low', 'Top rated'])
                PopupMenuItem(value: s, child: Text(s)),
            ],
          ),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: CustomSearchBar(onChanged: (v) => setState(() => _query = v.trim())),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(spacing: 8, children: [
          for (final c in ['All', ...categories])
            ChoiceChip(
                label: Text(c),
                selected: c == _category,
                onSelected: (_) => setState(() => _category = c)),
        ]),
      ),
      Expanded(
        child: list.isEmpty
            ? const Center(child: Text('No products found. Try another search.'))
            : GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisExtent: 270, crossAxisSpacing: 12, mainAxisSpacing: 14),
                itemCount: list.length,
                itemBuilder: (_, i) => ProductCard(
                    key: ValueKey(list[i].id), product: list[i], source: 'shop'),
              ),
      ),
    ]);
  }
}
