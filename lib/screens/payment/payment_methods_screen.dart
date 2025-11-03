import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  String selectedMethod = "Visa **** 4242";

  final List<Map<String, dynamic>> paymentMethods = [
    {
      "name": "Visa **** 4242",
      "icon": Icons.credit_card,
      "subtitle": "Expires 09/27"
    },
    {
      "name": "Momo Wallet",
      "icon": Icons.account_balance_wallet_outlined,
      "subtitle": "Linked with phone number"
    },
    {
      "name": "Cash on Delivery (COD)",
      "icon": Icons.money_outlined,
      "subtitle": "Pay when you receive"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Payment Methods',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: paymentMethods.length,
        itemBuilder: (context, index) {
          final method = paymentMethods[index];
          final isSelected = method["name"] == selectedMethod;

          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(bottom: 12),
            elevation: isSelected ? 3 : 1,
            child: ListTile(
              leading: Icon(
                method["icon"],
                color: Colors.orangeAccent,
              ),
              title: Text(
                method["name"],
                style: GoogleFonts.poppins(
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              subtitle: Text(
                method["subtitle"],
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : const Icon(Icons.circle_outlined, color: Colors.grey),
              onTap: () {
                setState(() {
                  selectedMethod = method["name"];
                });

                // ✅ Trả kết quả về màn Checkout sau 300ms
                Future.delayed(const Duration(milliseconds: 300), () {
                  Navigator.pop(context, selectedMethod);
                });
              },
            ),
          );
        },
      ),
    );
  }
}
