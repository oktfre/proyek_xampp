class SupplierModel {
  final int? id;
  final String name;
  final String phone;
  final String email;
  final String type;
  final DateTime createdAt;

  SupplierModel({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.type,
    required this.createdAt,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) {
    return SupplierModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      type: json['type'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'type': type,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
