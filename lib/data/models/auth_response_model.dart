import 'package:equatable/equatable.dart';

/// Authentication Response Model
/// Represents the response from auth API
class AuthResponseModel extends Equatable {
  final String token;
  final bool success;
  final String message;
  final String? customerId;

  const AuthResponseModel({
    required this.token,
    required this.success,
    required this.message,
    this.customerId,
  });

  /// Create from JSON response
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] ?? '',
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      customerId: json['customer_id'],
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'success': success,
      'message': message,
      'customer_id': customerId,
    };
  }

  @override
  List<Object?> get props => [token, success, message, customerId];
}
