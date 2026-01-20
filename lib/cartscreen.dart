import 'package:cart/cartprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // watch listens to changes
    final cart = context.watch<Cartprovider>(); 

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return ListTile(
                  title: Text(item.name),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_shopping_cart),
                    onPressed: () => cart.removeItem(item),
                  ),
                );
              },
            ),
          ),
          Text('Total: \$${cart.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 24)),
          ElevatedButton(
            onPressed: () => cart.clearCart(),
            child: const Text('Clear Cart'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}