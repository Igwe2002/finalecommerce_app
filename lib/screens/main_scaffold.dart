import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_provider.dart';
import 'product_list_screen.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class MainScaffold extends ConsumerStatefulWidget {
  const MainScaffold({super.key});

  @override
  ConsumerState<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends ConsumerState<MainScaffold> {
  // Index de l'onglet sélectionné : simple état local (setState),
  // pas besoin d'un provider pour une donnée purement visuelle.
  int _currentIndex = 0;

  // BONUS : état local qui pilote l'animation "rebond" du badge panier.
  // On utilise une animation implicite (AnimatedScale), pas de
  // AnimationController : ça reste au niveau vu en cours.
  bool _isBumped = false;

  final List<Widget> _screens = const [
    ProductListScreen(),
    FavoritesScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final cartCount = ref.watch(cartItemCountProvider);

    // BONUS : ref.listen permet de réagir à un changement de provider
    // (ici, dès qu'un article est ajouté au panier) sans reconstruire
    // tout le widget. On bascule juste un booléen local, et c'est
    // AnimatedScale qui se charge d'animer la transition tout seul.
    ref.listen<int>(cartItemCountProvider, (previous, next) {
      if (previous != null && next > previous) {
        setState(() => _isBumped = true);
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted) setState(() => _isBumped = false);
        });
      }
    });

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Catalogue',
          ),
          const NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: AnimatedScale(
              scale: _isBumped ? 1.4 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: Badge(
                label: Text('$cartCount'),
                isLabelVisible: cartCount > 0,
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
            selectedIcon: const Icon(Icons.shopping_cart),
            label: 'Panier',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
