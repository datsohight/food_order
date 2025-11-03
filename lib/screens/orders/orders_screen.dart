import 'dart:math';
import 'package:flutter/material.dart';
import 'order_tracking_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final example = List.generate(
      3,
      (i) => {
        'id': 'ORD#${Random().nextInt(9999)}',
        'time': 'Today, ${i + 1} PM',
        'status': i == 0 ? 'Delivering' : 'Completed',
      },
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.separated(
          itemCount: example.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, idx) {
            final e = example[idx];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                      Theme.of(context).colorScheme.secondaryContainer.withOpacity(0.2),
                  child: Icon(
                    Icons.delivery_dining,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                title: Text(e['id']!),
                subtitle: Text(e['time']!),
                trailing: Text(
                  e['status']!,
                  style: TextStyle(
                    color: e['status'] == 'Delivering'
                        ? Theme.of(context).primaryColor
                        : Colors.green,
                  ),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderTrackingScreen(
                      orderId: e['id']!,
                      status: e['status']!,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
