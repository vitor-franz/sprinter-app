import 'package:flutter/foundation.dart';

/// Represents the application user.
@immutable
final class User {
  /// Standard constructor.
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    required this.biography,
    required this.imageURL,
  });

  /// Unique identifier for the user.
  final int id;

  /// Name of the user.
  final String name;

  /// Email of the user.
  final String email;

  /// Username of the user profile, null until the user sets one.
  final String? username;

  /// Biography of the user profile, null until the user sets one.
  final String? biography;

  /// Profile picture of the user, null until the user sets one.
  final String? imageURL;

  /// Returns a [User] from the given JSON.
  factory User.fromJSON(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      username: json['username'],
      biography: json['biography'],
      imageURL: json['imageURL'],
    );
  }

  /// Returns an JSON from a [User].
  Map<String, dynamic> toJSON() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'username': username,
      'biography': biography,
      'imageURL': imageURL,
    };
  }
}

/// Represents the user credentials for authentication actions.
@immutable
final class UserCredentials {
  /// Standard constructor.
  const UserCredentials({
    this.name,
    required this.email,
    required this.password,
  });

  /// Name of the user.
  final String? name;

  /// Email of the user.
  final String email;

  /// Password of the user.
  final String password;

  /// Returns a copy of these [UserCredentials] with the given fields replaced.
  UserCredentials copyWith({String? name, String? email, String? password}) {
    return UserCredentials(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  /// Returns JSON from [UserCredentials].
  Map<String, dynamic> toJSON() {
    return {
      if (name != null) 'name': name,
      'email': email,
      'password': password,
    };
  }
}
