import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kycverify/app/theme/app_colors.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status.dart';
import 'package:kycverify/features/kyc_verification/domain/models/verification_status_progress.dart';
import 'package:kycverify/features/kyc_verification/presentation/models/kyc_verification_flow_args.dart';
import 'package:kycverify/features/kyc_verification/presentation/providers/kyc_verification_providers.dart';
import 'package:kycverify/features/kyc_verification/presentation/utils/verification_copy.dart';
import 'package:kycverify/features/kyc_verification/presentation/widgets/glass_card.dart';

class VerificationProgressScreen extends ConsumerStatefulWidget {
  const VerificationProgressScreen({super.key, required this.args});

  final KycVerificationFlowArgs args;

  @override
  ConsumerState<VerificationProgressScreen> createState() =>
      _VerificationProgressScreenState();
}

class _VerificationProgressScreenState
    extends ConsumerState<VerificationProgressScreen> {
  StreamSubscription<KycSession>? _subscription;
  KycSession? _session;
  String? _error;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _start() {
    final repository = ref.read(kycVerificationRepositoryProvider);
    final liveUpdateService = ref.read(liveUpdateServiceProvider);

    _subscription = repository
        .startVerification(
          sessionId: widget.args.sessionId,
          idNumber: widget.args.idNumber,
          idType: widget.args.idType,
          biometricType: widget.args.biometricType,
          capturedImageRef: widget.args.capturedImageRef,
          referencePhotoUrl: widget.args.referencePhotoUrl,
        )
        .listen(
          (session) {
            if (!mounted) {
              return;
            }
            final oldStepIndex = _session?.status.stepIndex ?? -1;
            setState(() {
              _session = session;
              _error = null;
            });
            if (session.status.stepIndex > oldStepIndex) {
              HapticFeedback.lightImpact();
            }

            if (oldStepIndex == -1) {
              liveUpdateService.startVerification(session);
            } else if (session.isTerminal) {
              liveUpdateService.endVerification(
                session.sessionId,
                approved: session.isApproved ?? false,
              );
            } else {
              liveUpdateService.updateVerification(session);
            }

            if (session.isTerminal) {
              context.go('/verification/result', extra: session);
            }
          },
          onError: (Object error, StackTrace stackTrace) {
            if (!mounted) {
              return;
            }
            setState(() {
              _error = error.toString();
            });
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    final session =
        _session ??
        KycSession(
          sessionId: widget.args.sessionId,
          userName: widget.args.previewIdentity.fullName,
          status: VerificationStatus.submitted(
            idNumber: widget.args.idNumber,
            idType: widget.args.idType,
            timestamp: DateTime.now(),
          ),
          createdAt: DateTime.now(),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Verification progress')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              borderRadius: 16,
              child: Row(
                children: [
                  Hero(
                    tag: 'profile_avatar',
                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.accent.withValues(alpha: 0.18),
                      child: Material(
                        type: MaterialType.transparency,
                        child: Text(
                          widget.args.previewIdentity.fullName
                              .split(' ')
                              .map((part) => part.isEmpty ? '' : part[0])
                              .take(2)
                              .join(),
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.args.previewIdentity.fullName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${widget.args.idType}: ${widget.args.idNumber}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              displayTitleFor(session.status),
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 6),
            Text('${displayProgressLabelFor(session.status)} steps complete'),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                minHeight: 8,
                value:
                    session.status.stepIndex /
                    VerificationStatusProgress.totalSteps,
              ),
            ),
            const SizedBox(height: 16),
            if (_error != null) ...[
              Text(_error!, style: const TextStyle(color: AppColors.error)),
              const SizedBox(height: 16),
            ],
            ..._buildTimeline(context, session),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTimeline(BuildContext context, KycSession session) {
    final currentStep = session.status.stepIndex;
    final steps = <_TimelineStep>[
      const _TimelineStep(
        index: 1,
        label: 'Submitted',
        subtitle: 'ID captured and queued',
      ),
      const _TimelineStep(
        index: 2,
        label: 'Central DB',
        subtitle: 'Checking the ID against the registry',
      ),
      const _TimelineStep(
        index: 3,
        label: 'Identity retrieved',
        subtitle: 'Review the retrieved identity',
      ),
      const _TimelineStep(
        index: 4,
        label: 'Watchlist screening',
        subtitle: 'PEP, sanctions, and police database checks',
      ),
      const _TimelineStep(
        index: 5,
        label: 'Biometric verification',
        subtitle: 'Matching the captured face with the reference photo',
      ),
      const _TimelineStep(
        index: 6,
        label: 'Risk assessment',
        subtitle: 'Synthesizing the final score',
      ),
    ];

    return [
      for (final step in steps) ...[
        _StaggeredTimelineRow(
          index: step.index,
          child: _TimelineRow(
            step: step,
            state: _stateForStep(currentStep, step.index, session.status),
          ),
        ),
        const SizedBox(height: 12),
      ],
    ];
  }

  _TimelineState _stateForStep(
    int currentStep,
    int stepIndex,
    VerificationStatus status,
  ) {
    if (currentStep > stepIndex) {
      return _TimelineState.completed;
    }
    if (currentStep < stepIndex) {
      return _TimelineState.pending;
    }
    return _TimelineState.current;
  }
}

class _TimelineStep {
  const _TimelineStep({
    required this.index,
    required this.label,
    required this.subtitle,
  });

  final int index;
  final String label;
  final String subtitle;
}

enum _TimelineState { completed, current, pending }

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.step, required this.state});

  final _TimelineStep step;
  final _TimelineState state;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      _TimelineState.completed => AppColors.success,
      _TimelineState.current => AppColors.accent,
      _TimelineState.pending => AppColors.textSecondary,
    };
    final icon = switch (state) {
      _TimelineState.completed => Icons.check_circle_rounded,
      _TimelineState.current => Icons.radio_button_checked_rounded,
      _TimelineState.pending => Icons.radio_button_off_rounded,
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: state == _TimelineState.current
              ? AppColors.accent.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.06),
          width: state == _TimelineState.current ? 1.5 : 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.label,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(step.subtitle),
              ],
            ),
          ),
          Text(
            '#${step.index}',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _StaggeredTimelineRow extends StatefulWidget {
  const _StaggeredTimelineRow({required this.child, required this.index});

  final Widget child;
  final int index;

  @override
  State<_StaggeredTimelineRow> createState() => _StaggeredTimelineRowState();
}

class _StaggeredTimelineRowState extends State<_StaggeredTimelineRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(position: _slideAnimation, child: widget.child),
    );
  }
}
