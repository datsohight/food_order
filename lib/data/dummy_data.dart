import '../models/food_item.dart';

final dummyFoods = <FoodItem>[
  FoodItem(id: 'b1', title: 'Extreme Cheese Whopper JR', subtitle: 'Flame-grilled beef + smoked bacon', basePrice: 5.99, image: 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=60', category: 'burger', sizePrices: {'S': 5.49, 'M': 5.99, 'L': 6.49}),
  FoodItem(id: 'b2', title: 'Crispy Chicken Burger', subtitle: 'Crunchy chicken with fresh lettuce', basePrice: 6.49, image: 'https://images.unsplash.com/photo-1606756794095-2a8f80a1a5f0?auto=format&fit=crop&w=800&q=60', category: 'burger', sizePrices: {'S': 5.99, 'M': 6.49, 'L': 6.99}),
  FoodItem(id: 'b3', title: 'Double Cheese Burger', subtitle: 'Double beef, double cheese', basePrice: 7.0, image: 'https://images.unsplash.com/photo-1551782450-a2132b4ba21d?auto=format&fit=crop&w=800&q=60', category: 'burger', sizePrices: {'S': 6.5, 'M': 7.0, 'L': 7.5}),
  FoodItem(id: 'f1', title: 'Red Apple', subtitle: 'Fresh farm apples', basePrice: 2.5, image: 'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?auto=format&fit=crop&w=800&q=60', category: 'fruit', sizePrices: {'S': 2.0, 'M': 2.5, 'L': 3.0}),
  FoodItem(id: 'f2', title: 'Dragon Fruit', subtitle: 'Tropical and sweet', basePrice: 3.0, image: 'https://images.unsplash.com/photo-1574226516831-e1dff420e10d?auto=format&fit=crop&w=800&q=60', category: 'fruit', sizePrices: {'S': 2.5, 'M': 3.0, 'L': 3.5}),
  FoodItem(id: 'f3', title: 'Broccoli Pack', subtitle: 'Green and healthy', basePrice: 4.2, image: 'https://images.unsplash.com/photo-1582515073490-3998131f3d0a?auto=format&fit=crop&w=800&q=60', category: 'fruit', sizePrices: {'S': 3.7, 'M': 4.2, 'L': 4.7}),
];
