class Provider {
  final String id;
  final String name;
  final String email;
  final String address;
  final String phoneNumber;

  Provider({
    required this.id,
    required this.name,
    required this.email,
    required this.address,
    required this.phoneNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'address': address,
      'phoneNumber': phoneNumber,
    };
  }

  factory Provider.fromMap(Map<String, dynamic> map) {
    return Provider(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      address: map['address'],
      phoneNumber: map['phoneNumber'],
    );
  }
}