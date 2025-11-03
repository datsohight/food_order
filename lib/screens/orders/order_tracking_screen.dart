import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;
  final String status;
  const OrderTrackingScreen({super.key, required this.orderId, required this.status});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Tracking')), body: Column(children: [Container(margin: const EdgeInsets.all(12), height: 240, decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(12)), child: Center(child: Icon(Icons.map, size: 96, color: Colors.grey[400]))), Padding(padding: const EdgeInsets.all(12.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Order: $orderId', style: const TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 8), Text('Status: $status'), const SizedBox(height: 12), Row(children: [CircleAvatar(child: Icon(Icons.person)), const SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [Text('Philippe Trousier'), Text('Driver')])]), const SizedBox(height: 12), LinearProgressIndicator(value: status == 'Delivering' ? 0.6 : 1.0, minHeight: 8)]) )]));
  }
}
