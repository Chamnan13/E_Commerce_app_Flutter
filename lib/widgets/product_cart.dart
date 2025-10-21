import 'package:e_commerce_app/model/item_cart.dart';
import 'package:e_commerce_app/features/product/product_detail_screen.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final Phone id;
  final String name;
  final double price;
  final String image;

  const ProductCard({
    super.key,
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailScreen(id: id, phone: id),
            ),
          ),
      child: Container(
        width: 160,
        margin: EdgeInsets.only(right: 16),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Image.asset(image, height: 80),
            SizedBox(height: 8),
            Text(name, style: TextStyle(fontSize: 14)),
            SizedBox(height: 4),
            Text(
              '\$$price',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
