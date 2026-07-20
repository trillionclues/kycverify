import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kycverify/app/theme/app_colors.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';
import 'package:kycverify/features/kyc_verification/presentation/utils/verification_copy.dart';
import 'package:kycverify/features/kyc_verification/presentation/widgets/confetti_overlay.dart';
import 'package:kycverify/features/kyc_verification/presentation/widgets/glass_card.dart';

class VerificationResultScreen extends StatelessWidget {
  const VerificationResultScreen({super.key, required this.session});

  final KycSession session;

  @override
  Widget build(BuildContext context) {
    final approved = session.status is Approved;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    approved ? Icons.verified_rounded : Icons.cancel_rounded,
                    size: 92,
                    color: approved ? AppColors.success : AppColors.error,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    approved ? 'Identity verified' : 'Verification unsuccessful',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    approved
                        ? 'Welcome, ${session.userName}. Your verification is complete.'
                        : displaySubtitleFor(session.status),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          approved ? 'Tier: Enhanced KYC' : 'Reason',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          approved
                              ? 'Verification ID: ${(session.status as Approved).verificationId}'
                              : displayTitleFor(session.status),
                        ),
                        if (!approved) ...[
                          const SizedBox(height: 8),
                          Text(displaySubtitleFor(session.status)),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  FilledButton(
                    onPressed: () => approved ? context.go('/home') : context.go('/verification'),
                    child: Text(approved ? 'Continue to Dashboard' : 'Try again'),
                  ),
                ],
              ),
            ),
          ),
          if (approved)
            const Positioned.fill(
              child: IgnorePointer(
                child: ConfettiOverlay(isPlay: true),
              ),
            ),
        ],
      ),
    );
  }
}
