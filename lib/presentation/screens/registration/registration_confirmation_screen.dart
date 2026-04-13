import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../home_screen.dart';

class RegistrationConfirmationScreen extends StatelessWidget {
  const RegistrationConfirmationScreen({super.key});

  void _onGotIt(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const Icon(
                Icons.check,
                size: 100,
                color: AppColors.primaryGreen,
              ),
              const SizedBox(height: 32),
              Text(
                "You're all done!",
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 24),
              const Text(
                'Hang tight! We are currently reviewing your account and will follow up with you in 2-3 business days. In the meantime, you can setup your inventory.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, height: 1.5),
              ),
              const Spacer(),
              CustomButton(
                text: 'Got it!',
                onPressed: () => _onGotIt(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
