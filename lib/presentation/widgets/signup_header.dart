import 'package:flutter/material.dart';

class SignupHeader extends StatelessWidget {
  final int step;
  final String title;

  const SignupHeader({
    super.key,
    required this.step,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Signup $step of 4',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ],
    );
  }
}
