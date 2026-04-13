import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/registration_provider.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/signup_header.dart';
import '../../../core/constants/app_colors.dart';
import 'registration_verification_screen.dart';

class RegistrationFarmScreen extends ConsumerStatefulWidget {
  const RegistrationFarmScreen({super.key});

  @override
  ConsumerState<RegistrationFarmScreen> createState() => _RegistrationFarmScreenState();
}

class _RegistrationFarmScreenState extends ConsumerState<RegistrationFarmScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _informalNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final state = ref.read(registrationProvider);
    _businessNameController.text = state.businessName;
    _informalNameController.text = state.informalName;
    _addressController.text = state.address;
    _cityController.text = state.city;
    _stateController.text = state.state;
    _zipCodeController.text = state.zipCode;
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    _informalNameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    super.dispose();
  }

  void _onContinue() {
    if (_formKey.currentState?.validate() ?? false) {
      ref.read(registrationProvider.notifier).updateFarmInfo(
        businessName: _businessNameController.text,
        informalName: _informalNameController.text,
        address: _addressController.text,
        city: _cityController.text,
        state: _stateController.text,
        zipCode: _zipCodeController.text,
      );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RegistrationVerificationScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text('FarmerEats', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 32),
                const SignupHeader(step: 2, title: 'Farm Info'),
                const SizedBox(height: 32),
                CustomTextField(
                  controller: _businessNameController,
                  hintText: 'Business Name',
                  prefixIcon: const Icon(Icons.business_outlined, size: 20, color: AppColors.textPrimary),
                  validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _informalNameController,
                  hintText: 'Informal Name',
                  prefixIcon: const Icon(Icons.emoji_emotions_outlined, size: 20, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _addressController,
                  hintText: 'Street Address',
                  prefixIcon: const Icon(Icons.home_outlined, size: 20, color: AppColors.textPrimary),
                  validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _cityController,
                  hintText: 'City',
                  prefixIcon: const Icon(Icons.location_city_outlined, size: 20, color: AppColors.textPrimary),
                  validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: CustomTextField(
                        controller: _stateController,
                        hintText: 'State',
                        // In real app might be a dropdown
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: CustomTextField(
                        controller: _zipCodeController,
                        hintText: 'Enter Zipcode',
                        keyboardType: TextInputType.number,
                        validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    SizedBox(
                      width: 140,
                      child: CustomButton(
                        text: 'Continue',
                        onPressed: _onContinue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
