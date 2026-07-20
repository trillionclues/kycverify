
import 'package:go_router/go_router.dart';
import 'package:kycverify/features/kyc_verification/domain/models/kyc_session.dart';
import 'package:kycverify/features/kyc_verification/presentation/models/kyc_verification_flow_args.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/biometric_capture_screen.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/home_screen.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/id_input_screen.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/identity_confirmation_screen.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/splash_screen.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/verification_progress_screen.dart';
import 'package:kycverify/features/kyc_verification/presentation/screens/verification_result_screen.dart';

final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/verification',
        builder: (context, state) => const IdInputScreen(),
      ),
      GoRoute(
        path: '/verification/confirm',
        builder: (context, state) => IdentityConfirmationScreen(
          args: state.extra! as KycVerificationFlowArgs,
        ),
      ),
      GoRoute(
        path: '/verification/capture',
        builder: (context, state) => BiometricCaptureScreen(
          args: state.extra! as KycVerificationFlowArgs,
        ),
      ),
      GoRoute(
        path: '/verification/progress',
        builder: (context, state) => VerificationProgressScreen(
          args: state.extra! as KycVerificationFlowArgs,
        ),
      ),
      GoRoute(
        path: '/verification/result',
        builder: (context, state) => VerificationResultScreen(
          session: state.extra! as KycSession,
        ),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
    ]);
