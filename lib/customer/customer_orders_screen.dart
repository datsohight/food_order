import 'package:flutter/material.dart';

class UserOrdersScreen extends StatelessWidget {
  const UserOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      {"id": "ORD#5107", "time": "Today, 1 PM", "status": "Delivering"},
      {"id": "ORD#2606", "time": "Today, 2 PM", "status": "Completed"},
      {"id": "ORD#6916", "time": "Today, 3 PM", "status": "Completed"},
    ];

    Color _getStatusColor(String status) {
      switch (status) {
        case "Completed":
          return Colors.green;
        case "Delivering":
          return Colors.orange;
        default:
          return Colors.grey;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        backgroundColor: Colors.teal,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Thoát trang',
          onPressed: () {
            Navigator.pop(context); // ← Quay lại màn trước (Home, chẳng hạn)
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal.shade100,
                child: const Icon(Icons.delivery_dining, color: Colors.orange),
              ),
              title: Text(order["id"]!),
              subtitle: Text(order["time"]!),
              trailing: Text(
                order["status"]!,
                style: TextStyle(
                  color: _getStatusColor(order["status"]!),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
