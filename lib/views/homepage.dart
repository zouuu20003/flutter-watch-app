import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test/controllers/homepage_controller.dart';
import 'package:test/views/watchdetail.dart';
import 'package:test/widgets/list-marque.dart';
import 'package:test/widgets/searchbar.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});

  final WatchController controller = Get.put(WatchController());

  @override
  Widget build(BuildContext context) {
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
                controller.selectBrand(brand);
              },
            ),

            const SizedBox(height: 10),

            // 🔹 Grille des produits
            Expanded(
              child: Obx(() => _buildWatchGrid(controller.displayedWatches)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWatchGrid(List<Map<String, dynamic>> watches) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 20,
        childAspectRatio: 0.8,
      ),
      itemCount: watches.length,
      itemBuilder: (context, index) {
        final watch = watches[index];
        return GestureDetector(
          onTap: () {
            Get.to(() => WatchDetailPage(watch: watch));
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(2, 3),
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
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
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
          ),
        );
      },
    );
  }
}
