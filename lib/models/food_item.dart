class FoodItem {
  final String id;
  final String title;
  final String subtitle;
  final double basePrice;
  final String image;
  final String category;
  final String description;
  final Map<String, double> sizePrices; // 👈 thêm thuộc tính giá theo size

  FoodItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.basePrice,
    required this.image,
    required this.category,
    this.description = '',
    required this.sizePrices, // 👈 thêm tham số bắt buộc
  });
}
