import 'package:flutter/material.dart';

class continer_select extends StatelessWidget {
  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  const continer_select({
    required this.name,
    required this.isSelected,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 10,
          ),
          decoration: BoxDecoration(
                   color: isSelected
              ? Colors.green
              : const Color.fromARGB(255, 14, 24, 19),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
          name,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        ),
      ),
    );
  }
}
