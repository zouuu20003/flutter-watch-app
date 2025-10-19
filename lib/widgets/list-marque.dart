import 'package:flutter/material.dart';

class BrandList extends StatefulWidget {
  final Function(String) onBrandSelected; // callback

  const BrandList({super.key, required this.onBrandSelected});

  @override
  State<BrandList> createState() => _BrandListState();
}

class _BrandListState extends State<BrandList> {
  final List<String> brands = [
    'Smart Watch',
    'Apple',
    'Samsung',
    'Xiaomi',
    'Huawei',
    'Amazfit',
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: brands.length,
        separatorBuilder: (context, index) => const SizedBox(width: 20),
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });

              widget.onBrandSelected(brands[index]); // 🔹 Envoie la marque
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  brands[index],
                  style: TextStyle(
                    fontFamily: 'Raleway',
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color:
                        isSelected ? Colors.deepPurple : Colors.grey.shade500,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                if (isSelected)
                  Container(
                    height: 2,
                    width: 25,
                    color: Colors.deepPurple,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
