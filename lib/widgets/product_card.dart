import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductCard({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(product.image, width: 60),
        title: Text(product.title, maxLines: 1),
        subtitle: Text("\$${product.price}"),
        onTap: onTap,
      ),
    );
  }
}
