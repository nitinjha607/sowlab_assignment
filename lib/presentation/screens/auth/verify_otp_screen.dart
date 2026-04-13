import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinput/pinput.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../../core/constants/app_colors.dart';
import 'reset_password_screen.dart';

class VerifyOtpScreen extends ConsumerStatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  ConsumerState<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends ConsumerState<VerifyOtpScreen> {
  final _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    if (_formKey.currentState?.validate() ?? false) {
      if (_otpController.text.length < 5) return; // Wait, Figma shows 5 or 4? Pinput default is 4. Let's say 4. No, wait, Figma shows 5 boxes. So length: 5. 

      setState(() { _isLoading = true; });
      final error = await ref.read(authRepositoryProvider).verifyOtp(_otpController.text);
      setState(() { _isLoading = false; });

      if (error == null) {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ResetPasswordScreen()),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 20, color: AppColors.textPrimary, fontWeight: FontWeight.w600),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(8),
      ),
    );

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
                 Text('Verify OTP', style: Theme.of(context).textTheme.displayLarge),
                 const SizedBox(height: 32),
                 Row(
                   children: [
                     const Text('Remember your password? ', style: TextStyle(color: AppColors.textSecondary)),
                     GestureDetector(
                       onTap: () {
                         // Pop until Login
                         Navigator.popUntil(context, (route) => route.isFirst);
                       },
                       child: const Text('Login', style: TextStyle(color: AppColors.primaryRed, fontWeight: FontWeight.bold)),
                     ),
                   ],
                 ),
                 const SizedBox(height: 48),
                 Center(
                   child: Pinput(
                     controller: _otpController,
                     length: 5, // Matching Figma
                     defaultPinTheme: defaultPinTheme,
                     focusedPinTheme: defaultPinTheme.copyWith(
                       decoration: defaultPinTheme.decoration!.copyWith(
                         border: Border.all(color: AppColors.primaryRed),
                       ),
                     ),
                   ),
                 ),
                 const SizedBox(height: 32),
                 CustomButton(
                   text: 'Submit',
                   isLoading: _isLoading,
                   onPressed: _verifyOtp,
                 ),
                 const SizedBox(height: 24),
                 Center(
                   child: GestureDetector(
                     onTap: () {
                       // Resend logic
                     },
                     child: const Text('Resend Code', style: TextStyle(decoration: TextDecoration.underline)),
                   ),
                 ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
