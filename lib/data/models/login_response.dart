class LoginResponse {
  final String? message;
  final Data? data;

  LoginResponse({
    this.message,
    this.data,
  });

  bool get success => data?.token != null;

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json['message'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
    );
  }
}

class Data {
  final String? token;
  final User? user;
  final Map<String, dynamic>? subscription;

  Data({
    this.token,
    this.user,
    this.subscription,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      subscription: json['subscription'],
    );
  }
}

class User {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? email;
  final String? jollyEmail;
  final String? country;

  User({
    this.id,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.email,
    this.jollyEmail,
    this.country,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      jollyEmail: json['jolly_email'],
      country: json['country'],
    );
  }
}

