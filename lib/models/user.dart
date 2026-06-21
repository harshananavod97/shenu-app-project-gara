/// Represents an application user (customer or admin).
class AppUser {
  final String id;
  final String name;
  final String email;
  final String password; // NOTE: stored locally for demo only (not for production).
  final String role; // 'customer' or 'admin'
  final String phone;
  final String address;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.role = 'customer',
    this.phone = '',
    this.address = '',
  });

  bool get isAdmin => role == 'admin';

  AppUser copyWith({
    String? name,
    String? email,
    String? password,
    String? role,
    String? phone,
    String? address,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'password': password,
        'role': role,
        'phone': phone,
        'address': address,
      };

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        id: json['id'] as String,
        name: json['name'] as String,
        email: json['email'] as String,
        password: json['password'] as String,
        role: (json['role'] as String?) ?? 'customer',
        phone: (json['phone'] as String?) ?? '',
        address: (json['address'] as String?) ?? '',
      );
}
