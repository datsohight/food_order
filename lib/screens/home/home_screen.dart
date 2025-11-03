import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../widgets/food_card.dart';
import '../../widgets/fruit_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tc;

  @override
  void initState() {
    super.initState();
    _tc = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Hello,', style: TextStyle(fontSize: 16, color: Colors.grey[700])), SizedBox(height: 4), Text('What do you want to eat?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]),
        CircleAvatar(backgroundColor: Theme.of(context).colorScheme.secondary.withOpacity(0.08), child: Icon(Icons.search, color: Theme.of(context).primaryColor))
      ])),

      TabBar(controller: _tc, indicator: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Theme.of(context).primaryColor.withOpacity(0.12)), labelColor: Theme.of(context).primaryColor, unselectedLabelColor: Colors.grey[600], tabs: const [Tab(text: 'Burgers'), Tab(text: 'Fresh')]),

      Expanded(child: TabBarView(controller: _tc, children: [
        Padding(padding: const EdgeInsets.all(12.0), child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.72, crossAxisSpacing: 12, mainAxisSpacing: 12), itemCount: dummyFoods.where((f) => f.category == 'burger').length, itemBuilder: (context, idx) {final items = dummyFoods.where((f) => f.category == 'burger').toList(); return FoodCard(food: items[idx]);})),

        Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: ListView.separated(itemCount: dummyFoods.where((f) => f.category == 'fruit').length, separatorBuilder: (_, __) => const SizedBox(height: 8), itemBuilder: (context, index) {final items = dummyFoods.where((f) => f.category == 'fruit').toList(); return FruitTile(food: items[index]);})),
      ]))
    ]);
  }
}
