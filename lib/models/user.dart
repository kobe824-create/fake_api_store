class User {
  final int id;
  final String email;
  final String username;
  final String firstname;
  final String lastname;
  final String phone;

  User({
    required this.id,
    required this.email,
    required this.username,
    required this.firstname,
    required this.lastname,
    required this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      username: json['username'],
      firstname: json['name']['firstname'],
      lastname: json['name']['lastname'],
      phone: json['phone'],
    );
  }

  String get fullName => '$firstname $lastname';
}
