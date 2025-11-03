import 'package:cloud_firestore/cloud_firestore.dart';

class Order {
  final String id;
  final String userId;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  final DateTime date;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.date,
  });

  /// 🔹 Dùng khi lưu đơn hàng mới lên Firestore
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items,
      'totalAmount': totalAmount,
      // ✅ Lưu ngày dưới dạng DateTime để Firestore tự chuyển thành Timestamp
      'date': Timestamp.fromDate(date),
    };
  }

  /// 🔹 Dùng khi lấy đơn hàng từ Firestore
  factory Order.fromMap(String id, Map<String, dynamic> data) {
    final rawDate = data['date'];
    DateTime parsedDate;

    if (rawDate is Timestamp) {
      // 🟢 Firestore lưu dạng Timestamp
      parsedDate = rawDate.toDate();
    } else if (rawDate is String) {
      // 🟢 Nếu là chuỗi ISO8601
      parsedDate = DateTime.tryParse(rawDate) ?? DateTime.now();
    } else {
      // 🟠 Nếu rỗng hoặc sai định dạng
      parsedDate = DateTime.now();
    }

    return Order(
      id: id,
      userId: data['userId'] ?? '',
      items: List<Map<String, dynamic>>.from(data['items'] ?? []),
      totalAmount: (data['totalAmount'] ?? 0).toDouble(),
      date: parsedDate,
    );
  }
}
