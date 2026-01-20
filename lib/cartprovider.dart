import 'package:cart/model.dart';
import 'package:flutter/material.dart';

class Cartprovider extends  ChangeNotifier{

  final List<Item> _items = [];

  List<Item> get items => _items;

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);

  void addItem(Item item) {
    _items.add(item);
    notifyListeners(); // Updates UI
  }

  void removeItem(Item item) {
    _items.remove(item);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
