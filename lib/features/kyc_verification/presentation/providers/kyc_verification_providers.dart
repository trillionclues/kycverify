import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kycverify/core/platform/live_update_service.dart';
import 'package:kycverify/features/kyc_verification/data/repositories/kyc_verification_repository_impl.dart';
import 'package:kycverify/features/kyc_verification/domain/repositories/kyc_verification_repository.dart';

final kycVerificationRepositoryProvider = Provider<KycVerificationRepository>((ref) {
  final repository = KycVerificationRepositoryImpl();
  ref.onDispose(repository.dispose);
  return repository;
});

final liveUpdateServiceProvider = Provider<LiveUpdateService>((ref) {
  return MethodChannelLiveUpdateService();
});
