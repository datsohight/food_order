import 'package:flutter/material.dart';

class AdminProductListScreen extends StatelessWidget {
  const AdminProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý sản phẩm'),
        backgroundColor: Colors.blueAccent,
      ),
      body: const Center(
        child: Text(
          '📦 Danh sách sản phẩm sẽ hiển thị ở đây',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
