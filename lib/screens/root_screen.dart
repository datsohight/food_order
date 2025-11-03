import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Screens
import 'home/home_screen.dart';
import 'cart/cart_screen.dart';
import 'orders/orders_screen.dart';
import 'profile/profile_screen.dart';
import '../admin/admin_home_screen.dart';
import 'auth/login_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    CartScreen(),
    OrdersScreen(),
    ProfileScreen(),
  ];

  /// 🔹 Lấy role của user hiện tại (admin / user)
  Stream<String> _getUserRoleStream() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      // Nếu chưa đăng nhập thì return role mặc định
      return Stream.value('guest');
    }

    return FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .map((snapshot) {
      final data = snapshot.data();
      return (data?['role'] ?? 'user').toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, userSnapshot) {
        // 🌀 Đang load
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // ❌ Chưa đăng nhập
        if (!userSnapshot.hasData) {
          return const LoginScreen();
        }

        // ✅ Đã đăng nhập → Kiểm tra role
        return StreamBuilder<String>(
          stream: _getUserRoleStream(),
          builder: (context, roleSnapshot) {
            if (roleSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            final role = roleSnapshot.data ?? 'user';

            // ⚙️ Nếu là admin → admin home
            if (role == 'admin') {
              return const AdminHomeScreen();
            }

            // 👤 Nếu là user → giao diện chính
            return Scaffold(
              body: SafeArea(
                child: IndexedStack(
                  index: _index,
                  children: _pages,
                ),
              ),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: _index,
                selectedItemColor: Theme.of(context).primaryColor,
                unselectedItemColor: Colors.grey,
                type: BottomNavigationBarType.fixed,
                onTap: (i) => setState(() => _index = i),
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                  BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
                  BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
                  BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
