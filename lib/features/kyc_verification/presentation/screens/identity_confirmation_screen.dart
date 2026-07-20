import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kycverify/app/theme/app_colors.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_event.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';
import 'package:kycverify/features/kyc_verification/presentation/models/kyc_verification_flow_args.dart';
import 'package:kycverify/features/kyc_verification/presentation/widgets/glass_card.dart';

class IdentityConfirmationScreen extends StatelessWidget {
  const IdentityConfirmationScreen({super.key, required this.args});

  final KycVerificationFlowArgs args;

  void _reject(BuildContext context) {
    final rejectedAt = DateTime.now();
    final session = KycSession(
      sessionId: args.sessionId,
      userName: args.previewIdentity.fullName,
      status: VerificationStatus.rejected(
        reason: 'identity_mismatch',
        rejectedAt: rejectedAt,
        canRetry: true,
      ),
      createdAt: rejectedAt,
      history: [
        VerificationEvent(
          status: VerificationStatus.rejected(
            reason: 'identity_mismatch',
            rejectedAt: rejectedAt,
            canRetry: true,
          ),
          occurredAt: rejectedAt,
        ),
      ],
    );
    context.go('/verification/result', extra: session);
  }

  @override
  Widget build(BuildContext context) {
    final identity = args.previewIdentity;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirm identity')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text('Check the details', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            const Text('Confirm this is the person you want to verify before the mock biometric step starts.'),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Hero(
                        tag: 'profile_avatar',
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: AppColors.accent.withValues(alpha: 0.18),
                          child: Material(
                            type: MaterialType.transparency,
                            child: Text(
                              identity.fullName.split(' ').map((part) => part.isEmpty ? '' : part[0]).take(2).join(),
                              style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(identity.fullName, style: Theme.of(context).textTheme.headlineSmall),
                            const SizedBox(height: 4),
                            Text('DOB: ${identity.dateOfBirth.year}-${identity.dateOfBirth.month.toString().padLeft(2, '0')}-${identity.dateOfBirth.day.toString().padLeft(2, '0')}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(identity.address),
                  const SizedBox(height: 16),
                  Text(
                    '${args.idType} ${args.idNumber}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go('/verification/capture', extra: args),
              child: const Text('Yes, this is me'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => _reject(context),
              child: const Text("This isn't me"),
            ),
          ],
        ),
      ),
    );
  }
}
