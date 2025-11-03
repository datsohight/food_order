import 'package:flutter/foundation.dart';
import '../models/food_item.dart';

class CartProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  void add(FoodItem food, String size) {
    final index = _items.indexWhere(
      (item) => item['food'].id == food.id && item['size'] == size,
    );

    if (index >= 0) {
      _items[index]['quantity'] += 1;
    } else {
      _items.add({
        'food': food,
        'size': size,
        'price': food.sizePrices[size] ?? food.basePrice,
        'quantity': 1,
      });
    }
    notifyListeners();
  }

  void remove(FoodItem food, String size) {
    final index = _items.indexWhere(
      (item) => item['food'].id == food.id && item['size'] == size,
    );

    if (index >= 0) {
      if (_items[index]['quantity'] > 1) {
        _items[index]['quantity'] -= 1;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
