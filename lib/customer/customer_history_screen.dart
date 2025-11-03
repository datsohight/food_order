import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import 'package:intl/intl.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrderProvider>().orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Lịch sử mua hàng"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: orders.isEmpty
          ? const Center(child: Text("Bạn chưa có đơn hàng nào"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(
                      "Tổng tiền: ${order.totalAmount.toStringAsFixed(0)}đ",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Ngày: ${DateFormat('dd/MM/yyyy HH:mm').format(order.date)}",
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text("Chi tiết đơn hàng"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: order.items.map((item) {
                              return ListTile(
                                leading: Image.network(item['image'], width: 40),
                                title: Text(item['title']),
                                subtitle:
                                    Text("${item['price'].toStringAsFixed(0)}đ"),
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
