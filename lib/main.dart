import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

// Providers
import 'providers/cart_provider.dart';

// Screens
import 'screens/root_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/intro/animated_text_demo_screen.dart';

// ✅ Thêm toàn bộ màn hình admin
import 'admin/admin_home_screen.dart';
import 'admin/admin_manage_food_screen.dart';
import 'admin/admin_product_list_screen.dart';
import 'admin/admin_orders_screen.dart';
import 'admin/admin_revenue_screen.dart';

// Theme
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint("✅ Firebase initialized successfully!");
  } catch (e) {
    debugPrint("⚠️ Firebase initialization failed: $e");
  }

  runApp(const FoodOrderApp());
}

class FoodOrderApp extends StatelessWidget {
  const FoodOrderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Food Order App',
        theme: AppTheme.lightTheme.copyWith(
          textTheme: GoogleFonts.poppinsTextTheme(
            Theme.of(context).textTheme,
          ),
        ),
        home: const SplashIntroWrapper(),

        // ✅ Thêm tất cả route admin ở đây
        routes: {
          '/admin-home': (context) => const AdminHomeScreen(),
          '/admin-foods': (context) => const AdminManageFoodScreen(),
          '/admin-products': (context) => const AdminProductListScreen(),
          '/admin-orders': (context) => const AdminOrdersScreen(),
          '/admin-revenue': (context) => const AdminRevenueScreen(),
        },
      ),
    );
  }
}

/// ✅ Widget khởi động: Hiển thị intro animation rồi chuyển sang Login/Root
class SplashIntroWrapper extends StatefulWidget {
  const SplashIntroWrapper({Key? key}) : super(key: key);

  @override
  State<SplashIntroWrapper> createState() => _SplashIntroWrapperState();
}

class _SplashIntroWrapperState extends State<SplashIntroWrapper> {
  bool _introDone = false;

  @override
  void initState() {
    super.initState();
    _startIntro();
  }

  Future<void> _startIntro() async {
    await Future.delayed(const Duration(seconds: 4));
    setState(() {
      _introDone = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_introDone) {
      return const AnimatedTextDemoScreen();
    }

    // ✅ Khi intro xong => Kiểm tra đăng nhập
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          // ✅ Nếu có user → Kiểm tra role trong Firestore
          return FutureBuilder<DocumentSnapshot>(
            future: FirebaseFirestore.instance
                .collection('users')
                .doc(snapshot.data!.uid)
                .get(),
            builder: (context, userSnapshot) {
              if (userSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              if (userSnapshot.hasError) {
                return const Scaffold(
                  body: Center(child: Text('Lỗi tải dữ liệu người dùng')),
                );
              }

              final userData =
                  userSnapshot.data?.data() as Map<String, dynamic>?;

              // ✅ Chuyển hướng đúng vai trò
              if (userData != null && userData['role'] == 'admin') {
                return const AdminHomeScreen(); // ✅ Admin
              } else {
                return const RootScreen(); // ✅ Người dùng
              }
            },
          );
        }

        // ✅ Nếu chưa đăng nhập
        return const LoginScreen();
      },
    );
  }
}
