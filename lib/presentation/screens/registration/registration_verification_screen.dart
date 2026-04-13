import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/registration_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/signup_header.dart';
import '../../../core/constants/app_colors.dart';
import 'registration_hours_screen.dart';

class RegistrationVerificationScreen extends ConsumerStatefulWidget {
  const RegistrationVerificationScreen({super.key});

  @override
  ConsumerState<RegistrationVerificationScreen> createState() => _RegistrationVerificationScreenState();
}

class _RegistrationVerificationScreenState extends ConsumerState<RegistrationVerificationScreen> {
  File? _selectedFile;

  @override
  void initState() {
    super.initState();
    _selectedFile = ref.read(registrationProvider).registrationProof;
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png', 'jpeg'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
      });
    }
  }

  void _onContinue() {
    if (_selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please attach proof of registration')),
      );
      return;
    }
    
    ref.read(registrationProvider.notifier).updateDocument(_selectedFile!);
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegistrationHoursScreen()),
    );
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
               const SignupHeader(step: 3, title: 'Verification'),
               const SizedBox(height: 32),
               const Text(
                 'Attached proof of Department of Agriculture registrations i.e. Florida Fresh, USDA Approved, USDA Organic',
                 style: TextStyle(color: AppColors.textSecondary, height: 1.5),
               ),
               const SizedBox(height: 48),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   const Text('Attach proof of registration'),
                   IconButton(
                     icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
                     style: IconButton.styleFrom(
                       backgroundColor: AppColors.primaryRed,
                       shape: const CircleBorder(),
                     ),
                     onPressed: _pickFile,
                   ),
                 ],
               ),
               const SizedBox(height: 32),
               if (_selectedFile != null)
                 Container(
                   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                   decoration: BoxDecoration(
                     color: AppColors.inputBackground,
                     borderRadius: BorderRadius.circular(8),
                   ),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       Expanded(
                         child: Text(
                           _selectedFile!.path.split('/').last,
                           style: const TextStyle(decoration: TextDecoration.underline),
                           overflow: TextOverflow.ellipsis,
                         ),
                       ),
                       GestureDetector(
                         onTap: () {
                           setState(() {
                             _selectedFile = null;
                           });
                         },
                         child: const Icon(Icons.close, size: 20),
                       )
                     ],
                   ),
                 ),
               const Spacer(),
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
    );
  }
}
