class AppUser {
  final String uid;          // ID người dùng trong Firebase Auth
  final String email;        // Email đăng nhập
  final String? name;        // Tên hiển thị
  final String? phoneNumber; // Số điện thoại
  final String? address;     // Địa chỉ giao hàng
  final String role;         // Vai trò: 'user' hoặc 'admin'

  AppUser({
    required this.uid,
    required this.email,
    this.name,
    this.phoneNumber,
    this.address,
    required this.role,
  });

  /// ✅ Tạo AppUser từ dữ liệu Firestore
  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'],
      phoneNumber: map['phoneNumber'],
      address: map['address'],
      role: map['role'] ?? 'user',
    );
  }

  /// ✅ Chuyển AppUser thành Map để lưu Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'phoneNumber': phoneNumber,
      'address': address,
      'role': role,
    };
  }
}
