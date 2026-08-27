import '../models/product.dart';

/// Simule un appel à une API distante.
/// Dans une vraie app, cette classe ferait un appel http.get(...).
class ProductRepository {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return _mockProducts;
  }
}

final List<Product> _mockProducts = [
  Product(
    id: 1,
    name: 'T-shirt Blanc',
    description:
        'T-shirt en coton bio, coupe classique, idéal pour un look décontracté au quotidien.',
    price: 19.99,
    imageUrl: 'https://picsum.photos/seed/tshirt1/400',
    category: 'Vêtements',
    rating: 4.2,
  ),
  Product(
    id: 2,
    name: 'Jean Slim Bleu',
    description:
        'Jean slim en denim stretch, confortable et résistant, se porte en toute occasion.',
    price: 49.90,
    imageUrl: 'https://picsum.photos/seed/jean2/400',
    category: 'Vêtements',
    rating: 4.5,
  ),
  Product(
    id: 3,
    name: 'Casquette Noire',
    description: 'Casquette ajustable en coton, protège du soleil avec style.',
    price: 14.50,
    imageUrl: 'https://picsum.photos/seed/cap3/400',
    category: 'Vêtements',
    rating: 3.9,
  ),
  Product(
    id: 4,
    name: 'Écouteurs Sans Fil',
    description:
        'Écouteurs Bluetooth avec réduction de bruit active et 20h d\'autonomie.',
    price: 79.99,
    imageUrl: 'https://picsum.photos/seed/earbuds4/400',
    category: 'Électronique',
    rating: 4.7,
  ),
  Product(
    id: 5,
    name: 'Montre Connectée',
    description:
        'Suivi d\'activité, notifications et mesure du rythme cardiaque en continu.',
    price: 129.00,
    imageUrl: 'https://picsum.photos/seed/watch5/400',
    category: 'Électronique',
    rating: 4.4,
  ),
  Product(
    id: 6,
    name: 'Chargeur Rapide USB-C',
    description: 'Chargeur 30W compatible avec la majorité des smartphones récents.',
    price: 22.90,
    imageUrl: 'https://picsum.photos/seed/charger6/400',
    category: 'Électronique',
    rating: 4.0,
  ),
  Product(
    id: 7,
    name: 'Lampe de Bureau LED',
    description: 'Lampe articulée à intensité réglable, parfaite pour le télétravail.',
    price: 34.99,
    imageUrl: 'https://picsum.photos/seed/lamp7/400',
    category: 'Maison',
    rating: 4.3,
  ),
  Product(
    id: 8,
    name: 'Set de Coussins',
    description: 'Lot de 2 coussins décoratifs en velours, plusieurs coloris disponibles.',
    price: 27.50,
    imageUrl: 'https://picsum.photos/seed/pillow8/400',
    category: 'Maison',
    rating: 4.1,
  ),
  Product(
    id: 9,
    name: 'Mug en Céramique',
    description: 'Mug artisanal de 350ml, passe au micro-ondes et au lave-vaisselle.',
    price: 9.99,
    imageUrl: 'https://picsum.photos/seed/mug9/400',
    category: 'Maison',
    rating: 4.6,
  ),
  Product(
    id: 10,
    name: 'Tapis de Yoga',
    description: 'Tapis antidérapant de 6mm d\'épaisseur, idéal pour le yoga et le fitness.',
    price: 24.90,
    imageUrl: 'https://picsum.photos/seed/yoga10/400',
    category: 'Sport',
    rating: 4.5,
  ),
  Product(
    id: 11,
    name: 'Gourde Isotherme',
    description: 'Garde les boissons froides 24h ou chaudes 12h, contenance 750ml.',
    price: 18.90,
    imageUrl: 'https://picsum.photos/seed/bottle11/400',
    category: 'Sport',
    rating: 4.8,
  ),
  Product(
    id: 12,
    name: 'Ballon de Basket',
    description: 'Ballon officiel taille 7, adhérence optimale en intérieur et extérieur.',
    price: 32.00,
    imageUrl: 'https://picsum.photos/seed/ball12/400',
    category: 'Sport',
    rating: 4.2,
  ),
];
