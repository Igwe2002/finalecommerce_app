import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/product_providers.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends ConsumerWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredProducts = ref.watch(filteredProductsProvider);
    final categoriesAsync = ref.watch(categoriesProvider);
    final filter = ref.watch(productFilterProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Catalogue')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Rechercher un produit...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) =>
                  ref.read(productFilterProvider.notifier).setSearchQuery(value),
            ),
          ),
          categoriesAsync.when(
            data: (categories) => SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final selected = filter.category == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) =>
                        ref.read(productFilterProvider.notifier).setCategory(category),
                  );
                },
              ),
            ),
            loading: () => const SizedBox(height: 40),
            error: (e, st) => const SizedBox.shrink(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text('Trier par : '),
                DropdownButton<SortOption>(
                  value: filter.sort,
                  items: const [
                    DropdownMenuItem(value: SortOption.aucun, child: Text('Défaut')),
                    DropdownMenuItem(
                        value: SortOption.prixCroissant, child: Text('Prix croissant')),
                    DropdownMenuItem(
                        value: SortOption.prixDecroissant, child: Text('Prix décroissant')),
                    DropdownMenuItem(
                        value: SortOption.meilleuresNotes, child: Text('Meilleures notes')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      ref.read(productFilterProvider.notifier).setSort(value);
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredProducts.when(
              data: (products) {
                if (products.isEmpty) {
                  return const Center(child: Text('Aucun produit trouvé'));
                }
                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => ProductDetailScreen(product: product)),
                        );
                      },
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => Center(child: Text('Erreur : $error')),
            ),
          ),
        ],
      ),
    );
  }
}
