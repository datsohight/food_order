import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AdminRevenueScreen extends StatelessWidget {
  const AdminRevenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Dữ liệu doanh thu mẫu (thêm số lượng món)
    final List<Map<String, dynamic>> revenueData = [
      {"month": "Th1", "revenue": 12000000, "orders": 120, "items": 350},
      {"month": "Th2", "revenue": 15000000, "orders": 140, "items": 420},
      {"month": "Th3", "revenue": 18000000, "orders": 170, "items": 480},
      {"month": "Th4", "revenue": 22000000, "orders": 200, "items": 560},
      {"month": "Th5", "revenue": 20000000, "orders": 185, "items": 510},
      {"month": "Th6", "revenue": 25000000, "orders": 230, "items": 620},
    ];

    // ✅ Tính tổng & trung bình
    final totalRevenue =
        revenueData.fold(0, (sum, e) => sum + (e['revenue'] as int));
    final totalOrders =
        revenueData.fold(0, (sum, e) => sum + (e['orders'] as int));
    final totalItems =
        revenueData.fold(0, (sum, e) => sum + (e['items'] as int));
    final avgRevenue =
        (totalRevenue / revenueData.length).toStringAsFixed(0);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Bảng Doanh Thu"),
        backgroundColor: Colors.green,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🧾 Tổng quan doanh thu
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildSummaryCard("Tổng doanh thu", _formatCurrency(totalRevenue)),
                _buildSummaryCard("Tổng đơn hàng", "$totalOrders đơn"),
                _buildSummaryCard("Tổng món đã bán", "$totalItems món"),
                _buildSummaryCard("Trung bình / tháng", _formatCurrency(int.parse(avgRevenue))),
              ],
            ),
            const SizedBox(height: 30),

            // 📊 Biểu đồ doanh thu
            const Text(
              "Biểu đồ doanh thu theo tháng",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: 1.5,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles:
                          SideTitles(showTitles: true, reservedSize: 40),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, _) {
                          if (value >= 0 &&
                              value < revenueData.length.toDouble()) {
                            return Text(
                              revenueData[value.toInt()]["month"],
                              style: const TextStyle(fontSize: 12),
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ),
                  ),
                  barGroups: revenueData.asMap().entries.map((entry) {
                    final index = entry.key;
                    final data = entry.value;
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: (data["revenue"] as int) / 1000000, // hiển thị theo triệu
                          color: Colors.green,
                          width: 18,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🧮 Danh sách chi tiết từng tháng
            const Text(
              "Chi tiết từng tháng",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...revenueData.map((e) => Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade100,
                      child: Text(e["month"]),
                    ),
                    title:
                        Text("Doanh thu: ${_formatCurrency(e["revenue"])} VNĐ"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Số đơn: ${e["orders"]} đơn"),
                        Text("Món đã bán: ${e["items"]} món"),
                      ],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  // 💰 Hàm định dạng tiền
  static String _formatCurrency(int amount) {
    return "${amount.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}₫";
  }

  // 📦 Widget hiển thị thẻ thống kê nhỏ
  Widget _buildSummaryCard(String title, String value) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title,
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
