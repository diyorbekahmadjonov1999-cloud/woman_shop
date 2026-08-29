import 'package:flutter/material.dart';
class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String description;
  final String oldPrice;
  final String price;

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.oldPrice,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // RASM
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            image,
            width: 165,
            height: 165,
            fit: BoxFit.cover,
          ),
        ),

        SizedBox(width: 15),

        // MA'LUMOTLAR
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                description,
                maxLines: 2,
              ),

              SizedBox(height: 10),

              Text(
                oldPrice,
                style: TextStyle(
                  decoration: TextDecoration.lineThrough,
                ),
              ),

              Text(
                price,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}