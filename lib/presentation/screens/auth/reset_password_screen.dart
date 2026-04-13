import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../../core/constants/app_colors.dart';
// Note: Normally resets to Login
import '../login_screen.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      if (_passwordController.text != _confirmController.text) return;
      
      setState(() { _isLoading = true; });
      final error = await ref.read(authRepositoryProvider).resetPassword(_passwordController.text, _confirmController.text);
      setState(() { _isLoading = false; });

      if (error == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password Reset Successful')));
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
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
                 Text('Reset Password', style: Theme.of(context).textTheme.displayLarge),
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
                 CustomTextField(
                   controller: _passwordController,
                   hintText: 'New Password',
                   obscureText: true,
                   prefixIcon: const Icon(Icons.lock_outline, size: 20, color: AppColors.textPrimary),
                   validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                 ),
                 const SizedBox(height: 24),
                 CustomTextField(
                   controller: _confirmController,
                   hintText: 'Confirm New Password',
                   obscureText: true,
                   prefixIcon: const Icon(Icons.lock_outline, size: 20, color: AppColors.textPrimary),
                   validator: (val) {
                     if (val == null || val.isEmpty) return 'Required';
                     if (val != _passwordController.text) return 'Passwords do not match';
                     return null;
                   },
                 ),
                 const SizedBox(height: 32),
                 CustomButton(
                   text: 'Submit',
                   isLoading: _isLoading,
                   onPressed: _submit,
                 ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
