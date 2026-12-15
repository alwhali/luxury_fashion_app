class AddressModel {
  final String firstName;
  final String lastName;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String phone;

  const AddressModel({
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.phone,
  });

  // Convert Map to AddressModel
  factory AddressModel.fromMap(Map<String, dynamic> map) {
    return AddressModel(
      firstName: map['first_Name'] ?? '',
      lastName: map['last_Name'] ?? '',
      address: map['adress'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      zipCode: map['zipCode'] ?? '',
      phone: map['phone'] ?? '',
    );
  }

  // Convert AddressModel to Map
  Map<String, dynamic> toMap() {
    return {
      'first_Name': firstName,
      'last_Name': lastName,
      'adress': address,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'phone': phone,
    };
  }
}
