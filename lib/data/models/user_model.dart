import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String? id;
  final String? firstName;
  final String? lastName;
  final String email;
  final String? password;
  final DateTime? createdAt;

  const UserModel({
    this.id,
    this.firstName,
    this.lastName,
    required this.email,
    this.password,
    this.createdAt,
  });

  /// Convert UserModel to JSON for register API request
  Map<String, dynamic> toRegisterJson() {
    return {
      'firstname': firstName,
      'lastname': lastName,
      'email': email,
      'password': password,
    };
  }

  /// Convert UserModel to JSON for login API request
  Map<String, dynamic> toLoginJson() {
    return {
      'email': email,
      'password': password,
    };
  }

  /// Create UserModel from JSON response
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String?,
      firstName: json['firstname'] as String? ?? json['firstName'] as String?,
      lastName: json['lastname'] as String? ?? json['lastName'] as String?,
      email: json['email'] as String? ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  /// Create a copy of UserModel with modified fields
  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? password,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, firstName, lastName, email, password, createdAt];
}
