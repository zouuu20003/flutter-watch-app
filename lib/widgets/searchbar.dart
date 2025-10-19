import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Champ de recherche
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search Product",
              hintStyle: TextStyle(color: Colors.grey.shade500),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 8, right: 4),
                child: SvgPicture.asset(
                  'assets/icons/Search.svg',
                  color: Colors.black,
                  height: 22,
                ),
              ),
              prefixIconConstraints:
                  const BoxConstraints(minWidth: 40, minHeight: 40),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(35),
                borderSide: BorderSide(color: Colors.grey.shade500)
              
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Bouton Category
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              'assets/icons/Category.svg',
              color: Colors.black,
              height: 22,
            ),
          ),
        ),
      ],
    );
  }
}
