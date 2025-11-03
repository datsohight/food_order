import 'package:flutter/material.dart';
import 'admin_edit_food_screen.dart'; // import file chỉnh sửa món

class AdminManageFoodScreen extends StatefulWidget {
  const AdminManageFoodScreen({super.key});

  @override
  State<AdminManageFoodScreen> createState() => _AdminManageFoodScreenState();
}

class _AdminManageFoodScreenState extends State<AdminManageFoodScreen> {
  final List<Map<String, dynamic>> _foods = [
    {"id": 1, "name": "Burger Bò", "price": 45000, "image": "🍔"},
    {"id": 2, "name": "Gà Rán", "price": 35000, "image": "🍗"},
    {"id": 3, "name": "Khoai Tây Chiên", "price": 25000, "image": "🍟"},
  ];

  void _deleteFood(Map<String, dynamic> food) {
    setState(() {
      _foods.remove(food);
    });
  }

  Future<void> _navigateToEdit({Map<String, dynamic>? food}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AdminEditFoodScreen(food: food),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        if (food == null) {
          // thêm món mới
          _foods.add(result);
        } else {
          // cập nhật món cũ
          final index = _foods.indexOf(food);
          _foods[index] = result;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quản lý món ăn"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: _foods.length,
        itemBuilder: (context, index) {
          final food = _foods[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Text(food['image'], style: const TextStyle(fontSize: 28)),
              title: Text(food['name']),
              subtitle: Text("${food['price']} VNĐ"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => _navigateToEdit(food: food),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteFood(food),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToEdit(),
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
