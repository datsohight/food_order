import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminManageFoodScreen extends StatefulWidget {
  const AdminManageFoodScreen({super.key});

  @override
  State<AdminManageFoodScreen> createState() => _AdminManageFoodScreenState();
}

class _AdminManageFoodScreenState extends State<AdminManageFoodScreen> {
  final CollectionReference _foodsCollection =
      FirebaseFirestore.instance.collection('foods'); // ✅ collection "foods"

  void _showFoodDialog({DocumentSnapshot? food}) {
    final TextEditingController nameController =
        TextEditingController(text: food?['name'] ?? '');
    final TextEditingController priceController =
        TextEditingController(text: food?['price']?.toString() ?? '');
    final TextEditingController imageController =
        TextEditingController(text: food?['image'] ?? '🍔');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(food == null ? 'Thêm món ăn' : 'Chỉnh sửa món ăn'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Tên món ăn'),
            ),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: 'Giá (VNĐ)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: imageController,
              decoration:
                  const InputDecoration(labelText: 'Biểu tượng (emoji hoặc link ảnh)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = nameController.text.trim();
              final price = int.tryParse(priceController.text) ?? 0;
              final image = imageController.text.trim();

              if (name.isEmpty || price <= 0) return;

              if (food == null) {
                // ➕ Thêm mới
                await _foodsCollection.add({
                  'name': name,
                  'price': price,
                  'image': image,
                  'createdAt': FieldValue.serverTimestamp(),
                });
              } else {
                // ✏️ Cập nhật
                await _foodsCollection.doc(food.id).update({
                  'name': name,
                  'price': price,
                  'image': image,
                });
              }

              Navigator.pop(ctx);
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteFood(String id) async {
    await _foodsCollection.doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quản lý món ăn"),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _foodsCollection.orderBy('createdAt', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Chưa có món ăn nào.'));
          }

          final foods = snapshot.data!.docs;

          return ListView.builder(
            itemCount: foods.length,
            itemBuilder: (context, index) {
              final food = foods[index];
              final name = food['name'];
              final price = food['price'];
              final image = food['image'];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: Text(
                    image,
                    style: const TextStyle(fontSize: 28),
                  ),
                  title: Text(name),
                  subtitle: Text('$price VNĐ'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () => _showFoodDialog(food: food),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final confirm = await showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Xác nhận xóa'),
                              content: Text('Bạn có chắc muốn xóa món "$name"?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: const Text('Hủy'),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red),
                                  child: const Text('Xóa'),
                                ),
                              ],
                            ),
                          );

                          if (confirm == true) {
                            _deleteFood(food.id);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFoodDialog(),
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
