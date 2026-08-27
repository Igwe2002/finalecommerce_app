import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_repository.dart';
import '../models/product.dart';

// ---------------------------------------------------------------
// PROVIDER 1 : le dépôt de données (accès aux produits mockés)
// ---------------------------------------------------------------
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

// ---------------------------------------------------------------
// PROVIDER 2 : la liste des produits (FutureProvider -> AsyncValue)
// ---------------------------------------------------------------
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.fetchProducts();
});

enum SortOption { aucun, prixCroissant, prixDecroissant, meilleuresNotes }

class ProductFilter {
  final String category;
  final SortOption sort;
  final String searchQuery;

  const ProductFilter({
    this.category = 'Tous',
    this.sort = SortOption.aucun,
    this.searchQuery = '',
  });

  ProductFilter copyWith({
    String? category,
    SortOption? sort,
    String? searchQuery,
  }) {
    return ProductFilter(
      category: category ?? this.category,
      sort: sort ?? this.sort,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

// ---------------------------------------------------------------
// PROVIDER 3 : l'état du filtre / tri (StateNotifierProvider)
// ---------------------------------------------------------------
class ProductFilterNotifier extends StateNotifier<ProductFilter> {
  ProductFilterNotifier() : super(const ProductFilter());

  void setCategory(String category) {
    state = state.copyWith(category: category);
  }

  void setSort(SortOption sort) {
    state = state.copyWith(sort: sort);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }
}

final productFilterProvider =
    StateNotifierProvider<ProductFilterNotifier, ProductFilter>((ref) {
  return ProductFilterNotifier();
});

// ---------------------------------------------------------------
// PROVIDER DÉRIVÉ : combine produits + filtre + tri
// Il "écoute" deux providers à la fois et recalcule automatiquement
// dès que l'un des deux change.
// ---------------------------------------------------------------
final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final productsAsync = ref.watch(productsProvider);
  final filter = ref.watch(productFilterProvider);

  return productsAsync.whenData((products) {
    var result = products.where((p) {
      final matchCategory =
          filter.category == 'Tous' || p.category == filter.category;
      final matchSearch = filter.searchQuery.isEmpty ||
          p.name.toLowerCase().contains(filter.searchQuery.toLowerCase());
      return matchCategory && matchSearch;
    }).toList();

    switch (filter.sort) {
      case SortOption.prixCroissant:
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.prixDecroissant:
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.meilleuresNotes:
        result.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.aucun:
        break;
    }
    return result;
  });
});

// Liste des catégories disponibles (dérivée des produits chargés)
final categoriesProvider = Provider<AsyncValue<List<String>>>((ref) {
  final productsAsync = ref.watch(productsProvider);
  return productsAsync.whenData((products) {
    final categories = products.map((p) => p.category).toSet().toList();
    categories.sort();
    return ['Tous', ...categories];
  });
});
