import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/constants/app_colors.dart';
import 'login_screen.dart';

class OnboardingItem {
  final Color backgroundColor;
  final Color buttonColor;
  final String title;
  final String description;
  final IconData icon;

  OnboardingItem({
    required this.backgroundColor,
    required this.buttonColor,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  final List<OnboardingItem> items = [
    OnboardingItem(
      backgroundColor: AppColors.primaryGreen,
      buttonColor: AppColors.primaryGreen,
      title: 'Quality',
      description:
          'Sell your farm fresh products directly to consumers, cutting out the middleman and reducing emissions of the global supply chain.',
      icon: Icons.eco,
    ),
    OnboardingItem(
      backgroundColor: AppColors.primaryRed,
      buttonColor: AppColors.primaryRed,
      title: 'Convenient',
      description:
          'Our team of delivery drivers will make sure your orders are picked up on time and promptly delivered to your customers.',
      icon: Icons.local_shipping,
    ),
    OnboardingItem(
      backgroundColor: AppColors.primaryYellow,
      buttonColor: AppColors.primaryYellow,
      title: 'Local',
      description:
          'We love the earth and know you do too! Join us in reducing our local carbon footprint one order at a time.',
      icon: Icons.public,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            color: item.backgroundColor,
            child: Column(
              children: [
                // Top half: Illustration Placeholder
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Icon(
                      item.icon,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ),
                // Bottom half: Content Card
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40.0),
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          item.title,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          item.description,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const Spacer(),
                        SmoothPageIndicator(
                          controller: _pageController,
                          count: items.length,
                          effect: const ExpandingDotsEffect(
                            activeDotColor: Colors.black,
                            dotColor: Colors.black26,
                            dotHeight: 8,
                            dotWidth: 8,
                          ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: item.buttonColor,
                            ),
                            onPressed: () {
                              if (index == items.length - 1) {
                                _navigateToLogin();
                              } else {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            child: const Text('Join the movement!'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: _navigateToLogin,
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Colors.black,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
