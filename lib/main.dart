import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/onboarding_page.dart';

void main() {
  runApp(const ProviderScope(child: SaahAutoApp()));
}

class SaahAutoApp extends StatelessWidget {
  const SaahAutoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saah Auto',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home:
          const OnboardingPage(), // Changed from AdminDashboardPage to OnboardingPage
    );
  }
}
