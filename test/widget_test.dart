import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_order_app/main.dart'; // ✅ tên project đúng theo pubspec.yaml

void main() {
  testWidgets('Ứng dụng FoodOrder khởi động thành công', (WidgetTester tester) async {
    // Khởi chạy ứng dụng chính
    await tester.pumpWidget(const FoodOrderApp());

    // Kiểm tra xem MaterialApp có xuất hiện không (tức là app đã build thành công)
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
