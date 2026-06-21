import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../viewmodels/cart_viewmodel.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(product.image, height: 200),
            const SizedBox(height: 20),

            Text(product.title, style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 10),

            Text(product.description),

            const SizedBox(height: 20),

            Text(
              "\$${product.price}",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                context.read<CartViewModel>().addToCart(product);

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Added To Cart")));
              },
              child: const Text("Add To Cart"),
            ),
          ],
        ),
      ),
    );
  }
}
