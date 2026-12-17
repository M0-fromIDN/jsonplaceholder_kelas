class Users {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String city;
  final String company;
  final String suite;
  final String street;
  final String zipcode;
  final String companyCatchPhrase;
  final String companyBusiness;

  Users({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.city,
    required this.company,
    required this.suite,
    required this.street,
    required this.zipcode,
    required this.companyCatchPhrase,
    required this.companyBusiness,
  });

  factory Users.fromJson(Map<String, dynamic> json) {
    final address = json['address'] as Map<String, dynamic>? ?? {};
    final companyData = json['company'] as Map<String, dynamic>? ?? {};

    return Users(
      id: json['id'] as int,
      name: json['name'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      website: json['website'] as String,
      city: address['city'] as String? ?? '',
      company: companyData['name'] as String? ?? '',
      suite: address['suite'] as String? ?? '',
      street: address['street'] as String? ?? '',
      zipcode: address['zipcode'] as String? ?? '',
      companyCatchPhrase: companyData['catchPhrase'] as String? ?? '',
      companyBusiness: companyData['bs'] as String? ?? '',
    );
  }
}
