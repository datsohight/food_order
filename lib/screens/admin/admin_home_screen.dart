import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'admin_manage_food_screen.dart';
import 'admin_orders_screen.dart';
import 'admin_revenue_screen.dart';
import 'admin_product_list_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  Future<int> _getCount(String collection) async {
    final snapshot = await FirebaseFirestore.instance.collection(collection).get();
    return snapshot.size;
  }

  Future<double> _getTotalRevenue() async {
    final snapshot = await FirebaseFirestore.instance.collection('orders').get();
    double total = 0;
    for (var doc in snapshot.docs) {
      final items = doc['items'] as List<dynamic>? ?? [];
      for (var item in items) {
        final price = (item['price'] ?? 0).toDouble();
        final qty = (item['quantity'] ?? 0) as int;
        total += price * qty;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat('#,##0', 'vi_VN');

    return Scaffold(
      appBar: AppBar(
        title: const Text('📊 Trang quản trị'),
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder(
        future: Future.wait([
          _getCount('foods'),
          _getCount('orders'),
          _getTotalRevenue(),
        ]),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final foodCount = snapshot.data![0] as int;
          final orderCount = snapshot.data![1] as int;
          final totalRevenue = snapshot.data![2] as double;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tổng quan hệ thống',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatCard('🍔 Món ăn', '$foodCount', Colors.orange),
                    _buildStatCard('🛒 Đơn hàng', '$orderCount', Colors.blue),
                    _buildStatCard('💰 Doanh thu', '${currencyFormat.format(totalRevenue)}₫', Colors.green),
                  ],
                ),
                const SizedBox(height: 24),

                const Divider(),
                const SizedBox(height: 12),

                const Text(
                  'Quản lý chi tiết',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),

                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildMenuCard(
                      context,
                      icon: Icons.fastfood,
                      color: Colors.orange,
                      label: "Món ăn",
                      screen: const AdminManageFoodScreen(),
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.list_alt,
                      color: Colors.blue,
                      label: "Đơn hàng",
                      screen: const AdminOrdersScreen(),
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.inventory,
                      color: Colors.deepPurple,
                      label: "Sản phẩm",
                      screen: const AdminProductListScreen(),
                    ),
                    _buildMenuCard(
                      context,
                      icon: Icons.bar_chart,
                      color: Colors.green,
                      label: "Doanh thu",
                      screen: const AdminRevenueScreen(),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 6),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context,
      {required IconData icon,
      required Color color,
      required String label,
      required Widget screen}) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 40),
              const SizedBox(height: 8),
              Text(label, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
