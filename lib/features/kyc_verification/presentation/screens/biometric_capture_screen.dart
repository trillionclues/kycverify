import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kycverify/app/theme/app_colors.dart';
import 'package:kycverify/features/kyc_verification/presentation/models/kyc_verification_flow_args.dart';

class BiometricCaptureScreen extends StatefulWidget {
  const BiometricCaptureScreen({super.key, required this.args});

  final KycVerificationFlowArgs args;

  @override
  State<BiometricCaptureScreen> createState() => _BiometricCaptureScreenState();
}

class _BiometricCaptureScreenState extends State<BiometricCaptureScreen> {
  Timer? _timer;
  late final Duration _advanceDelay;

  @override
  void initState() {
    super.initState();
    _advanceDelay = Duration(seconds: 2 + Random().nextInt(2));
    _timer = Timer(_advanceDelay, () {
      if (!mounted) {
        return;
      }
      context.go('/verification/progress', extra: widget.args);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biometric capture')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Align your face', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 8),
              const Text('This demo uses a placeholder capture panel and auto-advances after a short scan.'),
              const SizedBox(height: 28),
              AspectRatio(
                aspectRatio: 0.9,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF1D2340),
                        Color(0xFF0E1328),
                      ],
                    ),
                    border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
                  ),
                  child: Stack(
                    children: [
                      const Positioned.fill(
                        child: Opacity(
                          opacity: 0.22,
                          child: Icon(Icons.person_rounded, size: 220, color: Colors.white),
                        ),
                      ),
                      Center(
                        child: Container(
                          width: 220,
                          height: 280,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(120),
                            border: Border.all(color: AppColors.success, width: 2),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Text(
                            'Scanning... ${_advanceDelay.inSeconds}s',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.success),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const LinearProgressIndicator(value: null, minHeight: 3),
            ],
          ),
        ),
      ),
    );
  }
}
