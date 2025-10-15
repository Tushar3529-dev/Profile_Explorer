class User {
  final String name;
  final String image;
  final String age;
  final String city;
  final String country;
  final String nationality;
  final String email;
  final bool isLiked;

  const User({
    required this.name,
    required this.image,
    required this.age,
    required this.city,
    required this.country,
    required this.nationality,
    required this.email,
    this.isLiked = false,
  });

  User copyWith({bool? isLiked}) {
    return User(
      name: name,
      image: image,
      age: age,
      city: city,
      country: country,
      nationality: nationality,
      email: email,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  Map<String, dynamic> toMap() {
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

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? '',
      image: map['image'] ?? '',
      age: map['age'] ?? '',
      city: map['city'] ?? '',
      country: map['country'] ?? '',
      nationality: map['nationality'] ?? '',
      email: map['email'] ?? '',
      isLiked: map['isLiked'] ?? false,
    );
  }
}



/* class User {
  final String name;
  final String image;
  final String age;
  final String city;
  final String country;
  final String nationality;
  final String email;
  final bool isLiked;

  const User({
    required this.name,
    required this.image,
    required this.age,
    required this.city,
    required this.country,
    required this.nationality,
    required this.email,
    this.isLiked = false,
  });

  User copyWith({bool? isLiked}) {
    return User(
      name: name,
      image: image,
      age: age,
      city: city,
      country: country,
      nationality: nationality,
      email: email,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'image': image,
    'age': age,
    'city': city,
    'country': country,
    'nationality': nationality,
    'email': email,
    'isLiked': isLiked,
  };

  factory User.fromMap(Map<String, dynamic> map) => User(
    name: map['name'],
    image: map['image'],
    age: map['age'],
    city: map['city'],
    country: map['country'],
    nationality: map['nationality'],
    email: map['email'],
    isLiked: map['isLiked'] ?? false,
  );
}
 */