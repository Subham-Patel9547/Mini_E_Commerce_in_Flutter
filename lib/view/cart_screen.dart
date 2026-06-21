import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/cart_viewmodel.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartVM = context.watch<CartViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartVM.cart.length,
              itemBuilder: (context, index) {
                final item = cartVM.cart[index];

                return ListTile(
                  title: Text(item.title),
                  subtitle: Text("\$${item.price}"),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text("Total: \$${cartVM.totalPrice.toStringAsFixed(2)}"),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                    );
                  },
                  child: const Text("Checkout"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
