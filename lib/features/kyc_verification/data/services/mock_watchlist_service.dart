/*
  I’d choose the callback design here:

  Reason: this service reports local, temporary progress; the repository
  should translate those callbacks into the real Stream<KycSession>.
  It avoids creating a second stream abstraction solely for three events,
  while retaining typed Result handling.
 */

import 'dart:math';

import 'package:kycverify/core/utils/result.dart';
import 'package:kycverify/features/kyc_verification/domain/errors/kyc_api_error.dart';

class MockWatchlistService {
  final double failureRate;
  final Duration totalMinimumDelay;
  final int randomDelaySeconds;

  MockWatchlistService({
    this.failureRate = 0.03,
    this.totalMinimumDelay = const Duration(seconds: 2),
    this.randomDelaySeconds = 3,
}) : assert(failureRate >= 0 && failureRate <= 1),
        assert(randomDelaySeconds > 0);

  static const List<String> _checks = ["PEP", "Sanctions", "Police DB"];

  Future<Result<void, WatchlistHit>> screen({
    required void Function(int completed, int total) onProgress,
}) async {
    final random = Random();

    final hasWatchlistHit = random.nextDouble() < failureRate;
    final flaggedCheckIndex = hasWatchlistHit
        ? random.nextInt(_checks.length)
        : null;

    // Calculate total delay of 2-4secs, then divide it across the 3 checks
    final totalDelay = totalMinimumDelay +
        Duration(seconds: random.nextInt(randomDelaySeconds));
    final baseDelayMilliseconds = totalDelay.inMilliseconds ~/ _checks.length;
    final remainingMilliseconds = totalDelay.inMilliseconds % _checks.length;

    for(var index = 0; index < _checks.length; index++) {
      final checkDelay = Duration(
        milliseconds: baseDelayMilliseconds +
            (index < remainingMilliseconds ? 1 : 0)
      );

        await Future.delayed(checkDelay);
        if(index == flaggedCheckIndex) {
          return Result.err(const WatchlistHit());
        }
        onProgress(index + 1, _checks.length);
    }

    // Final step: return the successful Result.
    return Result.ok(null);
  }
}