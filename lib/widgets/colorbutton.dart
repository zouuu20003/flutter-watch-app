import 'package:flutter/material.dart';

class ColorButton extends StatelessWidget {
  final String label;
  final Color color;
  final bool isSelected;

  const ColorButton({
    super.key,
    required this.label,
    required this.color,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? const Color(0xFF5B41FF) : Colors.white,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // --- Cercle coloré ---
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.grey.shade400,
                width: 0.8,
              ),
            ),
          ),
          const SizedBox(width: 6),

        
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.black : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.normal : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
