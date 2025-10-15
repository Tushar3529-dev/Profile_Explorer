import 'package:profile_explorer/domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.name,
    required super.image,
    required super.age,
    required super.city,
    required super.country,
    required super.nationality,
    required super.email,
    super.isLiked = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final name = json['name']?['first'] ?? 'Unknown';
    final image = json['picture']?['large'] ?? '';
    final age = json['dob']?['age']?.toString() ?? '0';
    final city = json['location']?['city'] ?? 'Unknown';
    final country = json['location']?['country'] ?? 'Unknown';
    final nationality = json['nat'] ?? 'N/A';
    final email = json['email'] ?? 'No Email';

    return UserModel(
      name: name,
      image: image,
      age: age,
      city: city,
      country: country,
      nationality: nationality,
      email: email,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'age': age,
      'city': city,
      'country': country,
      'nationality': nationality,
      'email': email,
      'isLiked': isLiked,
    };
  }
}

// maps data model → domain entity
/* import 'package:profile_explorer/domain/entities/user.dart'; */

extension UserModelMapper on UserModel {
  User toEntity() => User(
    name: name,
    image: image,
    age: age,
    city: city,
    country: country,
    nationality: nationality,
    email: email,
    isLiked: isLiked,
  );
}
