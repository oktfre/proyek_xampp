enum UserRole { superadmin, admin, warehouse, cashier }

class UserModel {
  final String id;
  final String username;
  final String userId; // NIM / ID karyawan
  final String name;
  final String email;
  final String? phone;
  final String password;
  final UserRole role;
  final int accessLevel; // 1 superadmin, 2 admin, 3 gudang, 4 kasir

  UserModel({
    required this.id,
    required this.username,
    required this.userId,
    required this.name,
    required this.email,
    required this.password,
    this.phone,
    required this.role,
    int? accessLevel,
  }) : accessLevel = accessLevel ?? _roleToLevel(role);

  static int _roleToLevel(UserRole role) {
    switch (role) {
      case UserRole.superadmin:
        return 1;
      case UserRole.admin:
        return 2;
      case UserRole.warehouse:
        return 3;
      case UserRole.cashier:
        return 4;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'userId': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'role': role.name, // 'superadmin', 'admin', 'warehouse', 'cashier'
      'accessLevel': accessLevel,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    final role = _stringToRole(map['role']);
    return UserModel(
      id: map['id'].toString(),
      username: map['username'] ?? '',
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'],
      password: map['password'] ?? '',
      role: role,
      accessLevel: map['accessLevel'] ?? _roleToLevel(role),
    );
  }

  static UserRole _stringToRole(String? role) {
    switch (role) {
      case 'superadmin':
        return UserRole.superadmin;
      case 'admin':
        return UserRole.admin;
      case 'warehouse':
        return UserRole.warehouse;
      case 'cashier':
      default:
        return UserRole.cashier;
    }
  }
}
