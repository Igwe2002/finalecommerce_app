# E-commerce App — Flutter + Riverpod

Application e-commerce Flutter construite pour valider la maîtrise du
state management avec **Riverpod**.

## Fonctionnalités

- Catalogue de produits (grille + écran de détail)
- Panier d'achat (ajout, suppression, +/- quantité, total, "commande")
- Favoris persistés localement (survivent au redémarrage de l'app)
- Recherche, filtrage par catégorie et tri (prix, note)
- Écran de profil utilisateur (données mockées, chargées de façon asynchrone)

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Architecture en couches

```
lib/
 ├─ models/       -> classes de données pures (Product, CartItem, AppUser)
 ├─ data/         -> accès aux données (ProductRepository = "fausse API")
 ├─ providers/    -> toute la logique métier / état (Riverpod)
 ├─ screens/      -> les écrans, qui LISENT les providers (ConsumerWidget)
 └─ widgets/      -> composants réutilisables (ProductCard, CartItemTile)
```

Le principe : **les widgets ne contiennent aucune logique métier**. Ils se
contentent de lire l'état via `ref.watch(...)` et d'appeler des méthodes
via `ref.read(monProvider.notifier).maMethode(...)`. Toute la logique
(ajouter au panier, trier, persister les favoris...) vit dans les
providers, dans `lib/providers/`.

## Les providers utilisés

| # | Provider | Type | Rôle |
|---|----------|------|------|
| 1 | `productRepositoryProvider` | `Provider` | Fournit l'instance du dépôt de données (accès aux produits mockés) |
| 2 | `productsProvider` | `FutureProvider<List<Product>>` | Charge la liste des produits de façon asynchrone → expose un `AsyncValue` |
| 3 | `productFilterProvider` | `StateNotifierProvider<ProductFilterNotifier, ProductFilter>` | Stocke la catégorie sélectionnée, le texte de recherche et l'option de tri |
| 4 | `filteredProductsProvider` | `Provider<AsyncValue<List<Product>>>` | Provider **dérivé** : combine `productsProvider` + `productFilterProvider` pour produire la liste filtrée/triée. Se recalcule automatiquement quand l'un des deux change |
| 5 | `cartProvider` | `StateNotifierProvider<CartNotifier, List<CartItem>>` | Gère le panier : ajout, suppression, quantités |
| 6 | `favoritesProvider` | `StateNotifierProvider<FavoritesNotifier, Set<int>>` | Gère les favoris et les persiste avec `SharedPreferences` |
| 7 | `userProvider` | `FutureProvider<AppUser>` | Simule un appel réseau pour charger le profil utilisateur |

Deux providers dérivés supplémentaires (`cartTotalProvider`,
`cartItemCountProvider`, `categoriesProvider`) recalculent des valeurs à
partir des providers ci-dessus, pour éviter de dupliquer la logique dans
l'UI.

## Pourquoi ces choix

- **`StateNotifierProvider`** est utilisé partout où l'état change dans le
  temps suite à des actions utilisateur (panier, favoris, filtre) : on
  encapsule les règles métier dans une classe `StateNotifier`, et l'UI ne
  fait qu'appeler des méthodes.
- **`FutureProvider`** est utilisé pour les données qui viennent d'une
  source asynchrone (catalogue, profil) : Riverpod expose alors un
  `AsyncValue`, ce qui permet de gérer proprement les 3 états possibles
  avec `.when(data: ..., loading: ..., error: ...)` directement dans l'UI.
- **Les providers dérivés** (`filteredProductsProvider`,
  `cartTotalProvider`...) évitent de recalculer la même chose dans
  plusieurs widgets : un seul endroit "source de vérité", les widgets ne
  font qu'observer.
- La persistance des favoris utilise `SharedPreferences` : à chaque
  `toggleFavorite`, la nouvelle liste d'IDs est sauvegardée sur le
  disque, et rechargée automatiquement au démarrage du `FavoritesNotifier`.

## Gestion des états de chargement / erreur

Chaque écran qui dépend d'un `AsyncValue` (catalogue, favoris, profil)
utilise `.when()` pour afficher :
- un `CircularProgressIndicator` pendant le chargement,
- le contenu réel une fois les données disponibles,
- un message d'erreur si le chargement échoue.

## Bonus implémenté : animation à l'ajout au panier

Dans `main_scaffold.dart`, le badge de l'onglet Panier "rebondit"
(scale 1.0 → 1.4 → 1.0) à chaque ajout d'article, grâce à
`AnimatedScale` (animation implicite) piloté par un simple booléen
d'état local (`setState`). Le déclenchement se fait via
`ref.listen<int>(cartItemCountProvider, ...)` : Riverpod permet
d'écouter un provider et de réagir à ses changements (ici en basculant
le booléen `_isBumped`) sans reconstruire tout l'écran — une bonne
illustration de la différence entre `ref.watch` (reconstruit l'UI) et
`ref.listen` (déclenche un effet de bord).

## Pistes d'amélioration (non implémentées)

- Pagination du catalogue
- Persistance du panier (actuellement en mémoire uniquement)
