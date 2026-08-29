import 'package:flutter/material.dart';
class CategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;

  const CategoryCard({
    super.key,
    required this.icon,
    required this.title,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          child: SizedBox(
            width: 70,
            height: 70,
            child: Icon(icon),
          ),
        ),
        Text(title),
      ],
    );
  }
}