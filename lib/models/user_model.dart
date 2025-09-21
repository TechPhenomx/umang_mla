class User {
  final String name;
  final String address;
  final String aadharNumber;
  final String phoneNumber;
  final String email;
  final String constituency;

  User({
    required this.name,
    required this.address,
    required this.aadharNumber,
    required this.phoneNumber,
    required this.email,
    required this.constituency,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'aadharNumber': aadharNumber,
      'phoneNumber': phoneNumber,
      'email': email,
      'constituency': constituency,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      aadharNumber: map['aadharNumber'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      email: map['email'] ?? '',
      constituency: map['constituency'] ?? '',
    );
  }
}