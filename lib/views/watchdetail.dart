import 'package:flutter/material.dart';
import 'package:test/widgets/colorbutton.dart';

class WatchDetailPage extends StatefulWidget {
  final Map<String, dynamic> watch;
  const WatchDetailPage({super.key, required this.watch});

  @override
  State<WatchDetailPage> createState() => _WatchDetailPageState();
}

class _WatchDetailPageState extends State<WatchDetailPage> {
  int currentPage = 0;
  int infoPage = 0; // pour le carrousel "Description / Avis"
  final PageController _infoController = PageController();
  bool isFavorite = false; // Pour gérer le favoris

  @override
  Widget build(BuildContext context) {
    final List<String> images = widget.watch['imagedetail'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 248, 248, 249),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        // La flèche "back" reste à gauche
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
              print(isFavorite ? "Ajouté aux favoris !" : "Retiré des favoris !");
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Carousel des images ---
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: images.length,
                onPageChanged: (index) => setState(() => currentPage = index),
                itemBuilder: (context, index) => Image.asset(
                  images[index],
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // --- Indicateurs ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentPage == index ? 12 : 8,
                  height: currentPage == index ? 12 : 8,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? const Color(0xFF5B41FF)
                        : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- Nom + Review ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    widget.watch['name'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Icon(Icons.star, color: Colors.amber, size: 22),
                const SizedBox(width: 4),
                Text(
                  _extractRating(widget.watch['reviews']),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 5),
            Text(
              widget.watch['brand'],
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 5),
            Text(
              "\$${widget.watch['price']}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5B41FF),
              ),
            ),

            const SizedBox(height: 20),

            // --- Couleurs ---
            const Text(
              "Colors",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                ColorButton(
                  label: "Silver",
                  color: Colors.grey.shade400,
                  isSelected: widget.watch['color'] == "Silver",
                ),
                const SizedBox(width: 12),
                ColorButton(
                  label: "Bright Orange",
                  color: Colors.deepOrange,
                  isSelected: widget.watch['color'] == "Bright Orange",
                ),
                const SizedBox(width: 12),
                ColorButton(
                  label: "Starlight",
                  color: const Color(0xFFECE5C9),
                  isSelected: widget.watch['color'] == "Bright silver",
                ),
              ],
            ),

            const SizedBox(height: 25),

            // --- Onglets Description / Avis ---
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _tabButton("Description", 0),
                const SizedBox(width: 20),
                _tabButton("Avis", 1),
              ],
            ),

            const SizedBox(height: 8),

            // --- Contenu du carrousel ---
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: infoPage == 0
                  ? Padding(
                      key: const ValueKey(0),
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        widget.watch['description'],
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          fontStyle: FontStyle.normal,
                          fontFamily: 'Raleway',
                        ),
                      ),
                    )
                  : Padding(
                      key: const ValueKey(1),
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.watch['reviews'],
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            "Très bon produit 👍\nSuper autonomie et design élégant.",
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
            ),
            const SizedBox(height: 35),

            // --- Bouton Ajouter au panier ---
            Align(
              alignment: Alignment.center,
              child: Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF5B41FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.shopping_cart, color: Colors.white),
                  label: Text(
                    "Add to Cart | \$${widget.watch['price']}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// --- Boutons d’onglets (Description / Avis) ---
  Widget _tabButton(String label, int index) {
    final isSelected = infoPage == index;
    return GestureDetector(
      onTap: () {
        setState(() => infoPage = index);
      },
      child: Text(
        label,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: isSelected ? const Color(0xFF5B41FF) : Colors.grey,
          decoration:
              isSelected ? TextDecoration.underline : TextDecoration.none,
        ),
      ),
    );
  }

  /// --- Extraction du rating depuis la chaîne 'reviews' ---
  static String _extractRating(String reviewText) {
    final match = RegExp(r'⭐️+').firstMatch(reviewText);
    if (match != null) {
      final count = match.group(0)!.length.toDouble();
      if (reviewText.contains('☆')) return "${count - 0.5}";
      return count.toStringAsFixed(1);
    }
    return "4.0";
  }
}
