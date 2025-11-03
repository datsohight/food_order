import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart'; // ✅ dùng để format tiền

class AdminRevenueScreen extends StatelessWidget {
  const AdminRevenueScreen({super.key});

  Stream<QuerySnapshot> getOrders() {
    return FirebaseFirestore.instance.collection('orders').snapshots();
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat('#,##0', 'vi_VN');

    return Scaffold(
      appBar: AppBar(
        title: const Text("📊 Bảng doanh thu"),
        backgroundColor: Colors.green.shade600,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: getOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Chưa có đơn hàng nào."));
          }

          final orders = snapshot.data!.docs;

          double totalRevenue = 0;
          final Map<String, int> foodSales = {}; // món + số lượng

          for (var order in orders) {
            final items = order['items'] as List<dynamic>? ?? [];
            for (var item in items) {
              final name = item['name'] ?? 'Không rõ';
              final quantity = (item['quantity'] ?? 0) as int;
              final price = (item['price'] ?? 0).toDouble();

              totalRevenue += price * quantity;
              foodSales[name] = (foodSales[name] ?? 0) + quantity;
            }
          }

          // Sắp xếp theo số lượng bán giảm dần
          final sortedSales = foodSales.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value));

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ✅ Tổng doanh thu
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.attach_money, color: Colors.green, size: 30),
                      const SizedBox(width: 12),
                      Text(
                        "Tổng doanh thu: ${currencyFormat.format(totalRevenue)} VNĐ",
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                const Text(
                  "🥇 Top món ăn bán chạy:",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),

                Expanded(
                  child: ListView.builder(
                    itemCount: sortedSales.length,
                    itemBuilder: (context, index) {
                      final entry = sortedSales[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.green.shade100,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(color: Colors.black87),
                            ),
                          ),
                          title: Text(
                            entry.key,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          trailing: Text(
                            "× ${entry.value}",
                            style: const TextStyle(
                                color: Colors.green,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
