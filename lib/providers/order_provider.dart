import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order.dart' as app_models;
import '../models/food_item.dart';

class OrderProvider extends ChangeNotifier {
  final _db = FirebaseFirestore.instance;
  final List<app_models.Order> _orders = [];

  List<app_models.Order> get orders => List.unmodifiable(_orders);

  // 📦 Lưu đơn hàng mới
  Future<void> addOrder(
    String userId,
    List<FoodItem> cartItems,
    double total,
  ) async {
    final orderData = {
      'userId': userId,
      'items': cartItems.map((item) {
        // ✅ chọn đúng giá hiển thị
        final price = item.basePrice; // hoặc có thể cộng thêm giá theo size nếu có

        return {
          'id': item.id,
          'title': item.title,
          'price': price,
          'image': item.image,
          'size': item.sizePrices.isNotEmpty
              ? item.sizePrices.keys.first
              : '-', // nếu có size
          'quantity': 1, // tùy chỉnh theo logic giỏ hàng
        };
      }).toList(),
      'totalAmount': total,
      'date': DateTime.now().toIso8601String(),
    };

    // 🧾 Lưu lên Firestore
    final doc = await _db.collection('orders').add(orderData);

    // 🧠 Cập nhật local provider list
    _orders.insert(0, app_models.Order.fromMap(doc.id, orderData));
    notifyListeners();
  }

  // 📥 Lấy lịch sử đơn hàng của user
  Future<void> fetchUserOrders(String userId) async {
    final snapshot = await _db
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .get();

    _orders
      ..clear()
      ..addAll(snapshot.docs.map(
        (doc) => app_models.Order.fromMap(doc.id, doc.data()),
      ));
    notifyListeners();
  }
}
