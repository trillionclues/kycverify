import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const _PlaceholderScreen(label: 'Splash'),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const _PlaceholderScreen(label: 'Onboarding'),
      ),
      GoRoute(
        path: '/verification',
        builder: (context, state) => const _PlaceholderScreen(label: 'Verification'),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const _PlaceholderScreen(label: 'Home'),
      ),
    ]);


class _PlaceholderScreen extends StatelessWidget {
  final String label;
  const _PlaceholderScreen({required this.label});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(label, style: Theme.of(context).textTheme.headlineLarge),
      ),
    );
  }
}