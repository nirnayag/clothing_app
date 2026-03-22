// TODO: Uncomment when Hive adapters are generated
// import 'package:hive/hive.dart';
// part 'user_model.g.dart';

// @HiveType(typeId: 0)
class User {
  // @HiveField(0)
  final String id;
  
  // @HiveField(1)
  final String name;
  
  // @HiveField(2)
  final String email;
  
  // @HiveField(3)
  final String phone;
  
  // @HiveField(4)
  final String role;
  
  // @HiveField(5)
  final List<Address> addresses;
  
  // @HiveField(6)
  final DateTime createdAt;
  
  // @HiveField(7)
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.addresses,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(dynamic json) {
    // Debug the incoming data
    print('User.fromJson received: $json');
    
    if (json is! Map<String, dynamic>) {
      print('User.fromJson: json is not a Map<String, dynamic>');
      return User.empty();
    }
    
    // Direct extraction based on the observed API response format
    // {id: 6903d21685214d0a84aa79a3, name: Nirnay, email: test@example.com, phone: 7506384090, role: user}
    final Map<String, dynamic> data = json;
    
    // Extract fields directly
    final String userId = data['id']?.toString() ?? '';
    final String userName = data['name']?.toString() ?? '';
    final String userEmail = data['email']?.toString() ?? '';
    final String userPhone = data['phone']?.toString() ?? '';
    final String userRole = data['role']?.toString() ?? 'user';
    
    // Handle addresses if present
    List<Address> userAddresses = [];
    if (data['addresses'] is List) {
      try {
        userAddresses = List<Address>.from(
          (data['addresses'] as List).map((x) => Address.fromJson(x))
        );
      } catch (e) {
        print('Error parsing addresses: $e');
      }
    }
    
    // Handle dates
    DateTime createdDate = DateTime.now();
    DateTime updatedDate = DateTime.now();
    
    print('User.fromJson parsed: id=$userId, name=$userName, email=$userEmail, phone=$userPhone');
    
    return User(
      id: userId,
      name: userName,
      email: userEmail,
      phone: userPhone,
      role: userRole,
      addresses: userAddresses,
      createdAt: createdDate,
      updatedAt: updatedDate,
    );
  }
  
  // Create an empty user for cases where user data is not available
  factory User.empty() {
    return User(
      id: '',
      name: '',
      email: '',
      phone: '',
      role: 'user',
      addresses: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'addresses': addresses.map((x) => x.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
  
  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email, phone: $phone, role: $role, addressCount: ${addresses.length}}';
  }

  User copyWith({
    String? name,
    String? email,
    String? phone,
    String? role,
    List<Address>? addresses,
  }) {
    return User(
      id: this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      addresses: addresses ?? this.addresses,
      createdAt: this.createdAt,
      updatedAt: DateTime.now(),
    );
  }
}

// @HiveType(typeId: 1)
class Address {
  // @HiveField(0)
  final String? id;
  
  // @HiveField(1)
  final String street;
  
  // @HiveField(2)
  final String city;
  
  // @HiveField(3)
  final String state;
  
  // @HiveField(4)
  final String country;
  
  // @HiveField(5)
  final String zipCode;
  
  // @HiveField(6)
  final String phone;
  
  // @HiveField(7)
  final bool isDefault;

  Address({
    this.id,
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.zipCode,
    required this.phone,
    this.isDefault = false,
  });

  factory Address.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      return Address.empty();
    }
    
    final Map<String, dynamic> data = json;
    
    // Handle ID field
    String? addressId;
    if (data.containsKey('id')) addressId = data['id']?.toString();
    else if (data.containsKey('address_id')) addressId = data['address_id']?.toString();
    
    // Handle street field
    String streetAddress = '';
    if (data.containsKey('street')) streetAddress = data['street'] ?? '';
    else if (data.containsKey('address_line1')) streetAddress = data['address_line1'] ?? '';
    else if (data.containsKey('line1')) streetAddress = data['line1'] ?? '';
    
    // Handle city field
    String cityName = '';
    if (data.containsKey('city')) cityName = data['city'] ?? '';
    else if (data.containsKey('city_name')) cityName = data['city_name'] ?? '';
    
    // Handle state field
    String stateName = '';
    if (data.containsKey('state')) stateName = data['state'] ?? '';
    else if (data.containsKey('state_name')) stateName = data['state_name'] ?? '';
    else if (data.containsKey('province')) stateName = data['province'] ?? '';
    
    // Handle country field
    String countryName = '';
    if (data.containsKey('country')) countryName = data['country'] ?? '';
    else if (data.containsKey('country_name')) countryName = data['country_name'] ?? '';
    
    // Handle zipCode field
    String zip = '';
    if (data.containsKey('zipCode')) zip = data['zipCode'] ?? '';
    else if (data.containsKey('zip_code')) zip = data['zip_code'] ?? '';
    else if (data.containsKey('postal_code')) zip = data['postal_code'] ?? '';
    
    // Handle phone field
    String phoneNumber = '';
    if (data.containsKey('phone')) phoneNumber = data['phone'] ?? '';
    else if (data.containsKey('phone_number')) phoneNumber = data['phone_number'] ?? '';
    else if (data.containsKey('contact_number')) phoneNumber = data['contact_number'] ?? '';
    
    // Handle isDefault field
    bool defaultAddress = false;
    if (data.containsKey('isDefault')) defaultAddress = data['isDefault'] ?? false;
    else if (data.containsKey('is_default')) defaultAddress = data['is_default'] ?? false;
    else if (data.containsKey('default')) defaultAddress = data['default'] ?? false;
    
    return Address(
      id: addressId,
      street: streetAddress,
      city: cityName,
      state: stateName,
      country: countryName,
      zipCode: zip,
      phone: phoneNumber,
      isDefault: defaultAddress,
    );
  }
  
  // Create an empty address
  factory Address.empty() {
    return Address(
      id: null,
      street: '',
      city: '',
      state: '',
      country: '',
      zipCode: '',
      phone: '',
      isDefault: false,
    );
  }
  
  // Create a copy with updated fields
  Address copyWith({
    String? id,
    String? street,
    String? city,
    String? state,
    String? country,
    String? zipCode,
    String? phone,
    bool? isDefault,
  }) {
    return Address(
      id: id ?? this.id,
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      phone: phone ?? this.phone,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'street': street,
      'city': city,
      'state': state,
      'country': country,
      'zipCode': zipCode,
      'phone': phone,
      'isDefault': isDefault,
    };
  }
}
