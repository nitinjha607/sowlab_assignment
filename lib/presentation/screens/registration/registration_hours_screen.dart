import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/registration_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/signup_header.dart';
import '../../../core/constants/app_colors.dart';
import 'registration_confirmation_screen.dart';
import 'dart:convert';

class RegistrationHoursScreen extends ConsumerStatefulWidget {
  const RegistrationHoursScreen({super.key});

  @override
  ConsumerState<RegistrationHoursScreen> createState() => _RegistrationHoursScreenState();
}

class _RegistrationHoursScreenState extends ConsumerState<RegistrationHoursScreen> {
  final List<String> _days = ['M', 'T', 'W', 'Th', 'F', 'S', 'Su'];
  final List<String> _slots = [
    '8:00am - 10:00am',
    '10:00am - 1:00pm',
    '1:00pm - 4:00pm',
    '4:00pm - 7:00pm',
    '7:00pm - 10:00pm',
  ];

  String _selectedDay = 'M';
  final Map<String, List<String>> _selectedHours = {};
  bool _isLoading = false;

  void _toggleSlot(String slot) {
    setState(() {
      if (_selectedHours[_selectedDay] == null) {
        _selectedHours[_selectedDay] = [];
      }
      if (_selectedHours[_selectedDay]!.contains(slot)) {
        _selectedHours[_selectedDay]!.remove(slot);
      } else {
        _selectedHours[_selectedDay]!.add(slot);
      }
    });
  }

  Future<void> _submitRegistration() async {
    ref.read(registrationProvider.notifier).updateBusinessHours(_selectedHours);
    
    // Call API Integration
    setState(() { _isLoading = true; });
    final state = ref.read(registrationProvider);
    final authRepo = ref.read(authRepositoryProvider);
    final error = await authRepo.register(
      fullName: state.fullName,
      email: state.email,
      phone: state.phone,
      password: state.password,
      businessName: state.businessName,
      informalName: state.informalName,
      address: state.address,
      city: state.city,
      state: state.state,
      zipCode: state.zipCode,
      businessHours: jsonEncode(state.businessHours), // Convert map to JSON string
      registrationProof: state.registrationProof!,
    );
    
    setState(() { _isLoading = false; });
    
    if (error == null) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const RegistrationConfirmationScreen()),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text('FarmerEats', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
               const SizedBox(height: 32),
               const SignupHeader(step: 4, title: 'Business Hours'),
               const SizedBox(height: 32),
               const Text(
                 'Choose the hours your farm is open for pickups. This will allow customers to order deliveries.',
                 style: TextStyle(color: AppColors.textSecondary, height: 1.5),
               ),
               const SizedBox(height: 32),
               
               // Day Selector
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: _days.map((day) {
                   final isSelected = _selectedDay == day;
                   return GestureDetector(
                     onTap: () => setState(() => _selectedDay = day),
                     child: Container(
                       width: 36,
                       height: 36,
                       decoration: BoxDecoration(
                         color: isSelected ? AppColors.primaryRed : Colors.white,
                         border: Border.all(color: isSelected ? AppColors.primaryRed : AppColors.border),
                         borderRadius: BorderRadius.circular(8),
                       ),
                       alignment: Alignment.center,
                       child: Text(
                         day,
                         style: TextStyle(
                           color: isSelected ? Colors.white : AppColors.textSecondary,
                           fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                         ),
                       ),
                     ),
                   );
                 }).toList(),
               ),
               const SizedBox(height: 32),
               
               // Time Slots Grid
               Expanded(
                 child: GridView.builder(
                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                     crossAxisCount: 2,
                     childAspectRatio: 2.5,
                     crossAxisSpacing: 12,
                     mainAxisSpacing: 12,
                   ),
                   itemCount: _slots.length,
                   itemBuilder: (context, index) {
                     final slot = _slots[index];
                     final isSelected = _selectedHours[_selectedDay]?.contains(slot) ?? false;
                     return GestureDetector(
                       onTap: () => _toggleSlot(slot),
                       child: Container(
                         decoration: BoxDecoration(
                           color: isSelected ? AppColors.primaryYellow : AppColors.inputBackground,
                           borderRadius: BorderRadius.circular(8),
                         ),
                         alignment: Alignment.center,
                         child: Text(
                           slot,
                           style: TextStyle(
                             color: isSelected ? Colors.black : AppColors.textPrimary,
                             fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                           ),
                         ),
                       ),
                     );
                   },
                 ),
               ),
               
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
                       text: 'Signup',
                       isLoading: _isLoading,
                       onPressed: _submitRegistration,
                     ),
                   ),
                 ],
               ),
            ],
          ),
        ),
      ),
    );
  }
}
