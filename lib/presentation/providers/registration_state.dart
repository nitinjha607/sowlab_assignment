import 'dart:io';

class RegistrationState {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  
  final String businessName;
  final String informalName;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  
  final File? registrationProof;
  
  // E.g. {'mon': ['8:00am - 10:00am', '10:00am - 1:00pm']}
  final Map<String, List<String>> businessHours;

  RegistrationState({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.businessName = '',
    this.informalName = '',
    this.address = '',
    this.city = '',
    this.state = '',
    this.zipCode = '',
    this.registrationProof,
    this.businessHours = const {},
  });

  RegistrationState copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? password,
    String? businessName,
    String? informalName,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    File? registrationProof,
    Map<String, List<String>>? businessHours,
  }) {
    return RegistrationState(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      businessName: businessName ?? this.businessName,
      informalName: informalName ?? this.informalName,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      registrationProof: registrationProof ?? this.registrationProof,
      businessHours: businessHours ?? this.businessHours,
    );
  }
}
