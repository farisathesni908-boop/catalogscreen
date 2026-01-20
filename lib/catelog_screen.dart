import 'package:cart/cartprovider.dart';
import 'package:provider/provider.dart';

import 'package:cart/cartscreen.dart';
import 'package:flutter/material.dart';

import 'model.dart';

class CatalogScreen extends StatelessWidget {
  final List<Item> products = [
    Item(id: 1, name: 'Laptop', price: 999.99),
    Item(id: 2, name: 'Phone', price: 499.99),
    Item(id: 3, name: 'Mouse', price: 29.99),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalog'), actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen())),
        )
      ]),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return ListTile(
            title: Text(item.name),
            subtitle: Text('\$${item.price}'),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                // Accessing provider to add items
                context.read<Cartprovider>().addItem(item);
              },
            ),
          );
        },
      ),
    );
  }
}
