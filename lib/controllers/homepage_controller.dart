import 'package:get/get.dart';

class WatchController extends GetxController {
  // Liste de toutes les montres
  final watches = <Map<String, dynamic>>[
    {
      'brand': 'Apple',
      'image': 'assets/images/apple_watch.png',
      'imagedetail': ['assets/images/applede.png',
      'assets/images/applede.png',
      'assets/images/applede.png',],//comme j ai pas assez de photos
      'name': 'Apple Watch Series 9',
      'price': 349.99,
      'description':
          'The aluminium case is lightweight and made from 100 percent recycled aerospace grade alloy.',
      'reviews': '⭐️⭐️⭐️⭐️☆ (120 reviews)',
      'color':'Bright Orange'
    },
    {
      'brand': 'Samsung',
      'image': 'assets/images/galaxy_watch_4.png',
      'imagedetail': ['assets/images/galaxy4de.png',
      'assets/images/galaxy4de.png',
      'assets/images/galaxy4de.png',],
      'name': 'Galaxy Watch 4',
      'price': 249.99,
      'description': 'Track your fitness and notifications with style.',
      'reviews': '⭐️⭐️⭐️⭐️⭐️ (95 reviews)',
      'color':'Bright silver'

    },
    {
      'brand': 'Samsung',
      'image': 'assets/images/galaxy_watch_7.png',
      'imagedetail': ['assets/images/galaxyde.png',
      'assets/images/galaxyde.png',
      'assets/images/galaxyde.png',],
      'name': 'Galaxy Watch 7',
      'price': 279.99,
      'description': 'Premium Samsung watch with advanced health features.',
      'reviews': '⭐️⭐️⭐️⭐️☆ (60 reviews)',
      'color':'Silver'
    },
    {
      'brand': 'Amazfit',
      'image': 'assets/images/amazfit_gts_2.png',
      'imagedetail':['assets/images/amazitde.png',
      'assets/images/amazitde.png',
      'assets/images/amazitde.png',], 
      'name': 'Amazfit GTS 2',
      'price': 199.99,
      'description': 'Affordable smartwatch with great battery life.',
      'reviews': '⭐️⭐️⭐️⭐️☆ (85 reviews)',//j'ai fait un review statique car ya pas de bd
      'color':'Silver'},
  ].obs;

  // Filtrer par marque
  RxString selectedBrand = 'Smart Watch'.obs;

  List<Map<String, dynamic>> get displayedWatches {
    if (selectedBrand.value == 'Smart Watch') {
      return watches;
    } else {
      return watches.where((w) => w['brand'] == selectedBrand.value).toList();
    }
  }

  void selectBrand(String brand) {
    selectedBrand.value = brand;
  }


}
