import 'package:flutter/material.dart';

class AdminOrdersScreen extends StatelessWidget {
  const AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách mua hàng'),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          '🛒 Tất cả đơn hàng từ Firestore sẽ hiển thị ở đây',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
