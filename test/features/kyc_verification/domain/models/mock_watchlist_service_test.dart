import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:kycverify/features/kyc_verification/data/services/mock_watchlist_service.dart';
import 'package:kycverify/features/kyc_verification/domain/errors/kyc_api_error.dart';

void main() {
  group("MockWatchlistServiceTests", () {
    test("calls onProgress three times when no hit occurs", () async {
      final service = MockWatchlistService(
          failureRate: 0,
          totalMinimumDelay: Duration.zero,
          randomDelaySeconds: 1
      );

      final progressCalls = <(int, int)>[];
      final result = await service.screen(onProgress: (completed, total) => progressCalls.add((completed, total)));

      expect(result.isOk, isTrue);
      expect(progressCalls, [(1,3), (2,3), (3,3)]);
    });

    test("stops early and returns WatchlistHit when failure rate is one", () async {
      final service = MockWatchlistService(
          failureRate: 1,
          totalMinimumDelay: Duration.zero,
          randomDelaySeconds: 1
      );

      final progressCalls = <(int, int)>[];
      final result = await service.screen(onProgress: (completed, total) => progressCalls.add((completed, total)));
      expect(progressCalls.length, lessThan(3));

      result.when(ok: (_) => fail("Expected a watchlisthit"),
          err: (error) => expect(error, isA<WatchlistHit>()));
    });
  });
}