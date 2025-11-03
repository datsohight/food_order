import 'package:flutter/material.dart';

class AdminEditFoodScreen extends StatefulWidget {
  final Map<String, dynamic>? food; // nếu null => thêm món mới

  const AdminEditFoodScreen({super.key, this.food});

  @override
  State<AdminEditFoodScreen> createState() => _AdminEditFoodScreenState();
}

class _AdminEditFoodScreenState extends State<AdminEditFoodScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _imageController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.food?['name'] ?? '');
    _priceController =
        TextEditingController(text: widget.food?['price']?.toString() ?? '');
    _imageController =
        TextEditingController(text: widget.food?['image'] ?? '🍔');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _saveFood() {
    if (_formKey.currentState!.validate()) {
      final newFood = {
        "id": widget.food?['id'] ?? DateTime.now().millisecondsSinceEpoch,
        "name": _nameController.text,
        "price": int.tryParse(_priceController.text) ?? 0,
        "image": _imageController.text,
      };
      Navigator.pop(context, newFood); // gửi dữ liệu ngược lại
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.food != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Chỉnh sửa món ăn" : "Thêm món ăn"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Tên món ăn
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Tên món ăn',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Nhập tên món ăn' : null,
              ),
              const SizedBox(height: 16),

              // Giá món ăn
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Giá (VNĐ)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Nhập giá món ăn' : null,
              ),
              const SizedBox(height: 16),

              // Biểu tượng
              TextFormField(
                controller: _imageController,
                decoration: const InputDecoration(
                  labelText: 'Biểu tượng (emoji hoặc URL ảnh)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              // Nút lưu
              ElevatedButton.icon(
                onPressed: _saveFood,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.save),
                label: Text(
                  isEditing ? "Cập nhật" : "Thêm mới",
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
