class Product {
  final String name;
  final String brand;
  final String imagePath;
  final double price;

  Product({
    required this.name,
    required this.brand,
    required this.imagePath,
    required this.price,
  });
}


final List<Product> allProducts = [
  Product(
    name: 'Apple Watch SE',
    brand: 'Apple',
    imagePath: 'assets/images/apple_watch.png',
    price: 349.99,
  ),
  Product(
    name: 'Galaxy Watch 4',
    brand: 'Samsung',
    imagePath: 'assets/images/galaxy_watch_4.png',
    price: 249.99,
  ),
  Product(
    name: 'Amazfit GTS 2',
    brand: 'Amazfit',
    imagePath: 'assets/images/amazfit_gts_2.png',
    price: 199.99,
  ),
  Product(
    name: 'Galaxy Watch 7',
    brand: 'Samsung',
    imagePath: 'assets/images/galaxy_watch_7.png',
    price: 279.99,
  ),
];
