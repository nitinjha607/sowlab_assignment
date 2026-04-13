import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'registration_state.dart';

class RegistrationNotifier extends Notifier<RegistrationState> {
  @override
  RegistrationState build() => RegistrationState();

  void updateInfo({String? fullName, String? email, String? phone, String? password}) {
    state = state.copyWith(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
    );
  }

  void updateFarmInfo({
    String? businessName,
    String? informalName,
    String? address,
    String? city,
    String? state,
    String? zipCode,
  }) {
    RegistrationState currentState = this.state;
    this.state = currentState.copyWith(
      businessName: businessName,
      informalName: informalName,
      address: address,
      city: city,
      state: state,
      zipCode: zipCode,
    );
  }

  void updateDocument(File proof) {
    state = state.copyWith(registrationProof: proof);
  }

  void updateBusinessHours(Map<String, List<String>> hours) {
    state = state.copyWith(businessHours: hours);
  }
  
  void clear() {
    state = RegistrationState();
  }
}

final registrationProvider = NotifierProvider<RegistrationNotifier, RegistrationState>(RegistrationNotifier.new);
