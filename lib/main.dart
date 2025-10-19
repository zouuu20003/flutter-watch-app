import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/views/homepage.dart';
import 'package:test/widgets/list-marque.dart';
import 'package:test/widgets/searchbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Raleway',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}

/*class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String selectedBrand = 'Smart Watch';

  // 🟣 Toutes les montres avec leur marque
  final List<Map<String, dynamic>> allWatches = [
    {
      'brand': 'Apple',
      'image': 'assets/images/apple_watch.png',
      'name': 'Apple Watch Series 9',
      'price': 349.99,
    },
    {
      'brand': 'Samsung',
      'image': 'assets/images/galaxy_watch_4.png',
      'name': 'Galaxy Watch 4',
      'price': 249.99,
    },
   
    {
      'brand': 'Amazfit',
      'image': 'assets/images/amazfit_gts_2.png',
      'name': 'Amazfit GTS 2',
      'price': 199.99,
    },
     {
      'brand': 'Samsung',
      'image': 'assets/images/galaxy_watch_7.png',
      'name': 'Galaxy Watch 7',
      'price': 279.99,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // 🟢 Si "Smart Watch" sélectionné → toutes les montres
    // Sinon → seulement celles de la marque choisie
    final displayedWatches = selectedBrand == 'Smart Watch'
        ? allWatches
        : allWatches
            .where((watch) => watch['brand'] == selectedBrand)
            .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            const Text(
              "Find your suitable \nwatch now.",
              style: TextStyle(
                color: Colors.black,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 25),
            const CustomSearchBar(),
            const SizedBox(height: 20),

            // 🔹 Liste des marques
            BrandList(
              onBrandSelected: (brand) {
                setState(() {
                  selectedBrand = brand;
                });
              },
            ),

            const SizedBox(height:10),

            // 🔹 Grille des produits
            Expanded(
              child: _buildWatchGrid(displayedWatches),
            ),
          ],
        ),
      ),
    );
  }

  /// 🟣 Grille d'affichage des montres
  Widget _buildWatchGrid(List<Map<String, dynamic>> watches) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // deux colonnes
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: 0.8,
      ),
      itemCount: watches.length,
      itemBuilder: (context, index) {
        final watch = watches[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(2, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            
            children: [
              Image.asset(
                watch['image'],
                height: 100,
                fit: BoxFit.contain,
                
              ),
              const SizedBox(height: 10),
              Text(
                watch['name'],
                style: const TextStyle(
                  color:Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20
              
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(
                watch['brand'],
                style: const TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 15,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                "\$${watch['price']}",
                style: const TextStyle(
                 color: Color(0xFF5B41FF),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
*/