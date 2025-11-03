import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../admin/admin_home_screen.dart';
import '../customer/customer_home_screen.dart';
import 'auth/sign_in_screen.dart';

class RoleCheckScreen extends StatefulWidget {
  const RoleCheckScreen({super.key});

  @override
  State<RoleCheckScreen> createState() => _RoleCheckScreenState();
}

class _RoleCheckScreenState extends State<RoleCheckScreen> {
  final _auth = FirebaseAuth.instance;
  String? role;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _checkUserRole();
  }

  Future<void> _checkUserRole() async {
    final user = _auth.currentUser;
    if (user == null) {
      setState(() => loading = false);
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        role = (doc.data()?['role'] ?? 'user').toString();
      } else {
        role = 'user';
      }
    } catch (e) {
      debugPrint("Error getting role: $e");
      role = 'user';
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final user = _auth.currentUser;
    if (user == null) return const SignInScreen();

    if (role == 'admin') {
      return const AdminHomeScreen(); // ✅ admin riêng
    } else {
       return const HomeScreen(); // hoặc CustomerHomeScreen nếu bạn đổi tên class
    }
  }
}
