

import 'package:cart/cartprovider.dart';
import 'package:cart/catelog_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// import 'cart_provider.dart';
// import 'catalog_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Cartprovider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:CatalogScreen()
    );
  }
}