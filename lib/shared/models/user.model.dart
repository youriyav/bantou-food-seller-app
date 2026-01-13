class UserModel {
  final String id;
  final String email;
  final String lastName;
  final String firstName;
  final String role;
  final bool isAdmin;
  final String accessToken;
  final String refreshToken;  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.refreshToken,
    required this.isAdmin,
    required this.accessToken,
    this.role=''
  });

  // --- IMPLEMENTATION OF toJson ---
  /// Converts this UserModel instance into a map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'lastName': lastName,
      'firstName': firstName,
      'role': role,
      'isAdmin': isAdmin,
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }

  // --- RECOMMENDED: fromJson FACTORY CONSTRUCTOR ---
  /// Creates a UserModel instance from a map.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'],
      lastName: json['lastName'],
      firstName: json['firstName'],
      isAdmin: json['isAdmin'],
      role: json['role'],
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
    );
  }
}
