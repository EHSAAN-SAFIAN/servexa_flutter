class User {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? avatar;
  final bool? isOnline;
  final String? mode;
  final bool? isBothRoles;
  
  User({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.isOnline,
    this.mode,
    this.isBothRoles,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      avatar: json['avatar'],
      isOnline: json['is_online'],
      mode: json['mode'],
      isBothRoles: json['is_both_roles'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'is_online': isOnline,
      'mode': mode,
      'is_both_roles': isBothRoles,
    };
  }
}
