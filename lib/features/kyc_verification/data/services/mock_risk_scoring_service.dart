import 'dart:math';

import 'package:kycverify/core/constants/kyc_enums.dart';

class RiskAssessmentResult {
  const RiskAssessmentResult({
    required this.riskScore,
    required this.riskFactors,
  });

  final double riskScore;
  final List<RiskFactor> riskFactors;
}

class MockRiskScoringService {
  MockRiskScoringService({this.approvalRate = 0.95, this.riskThreshold = 0.70})
    : assert(approvalRate >= 0 && approvalRate <= 1),
      assert(riskThreshold >= 0 && riskThreshold <= 1);

  final double approvalRate;
  final double riskThreshold;

  RiskAssessmentResult assess({required double biometricConfidence}) {
    final random = Random();
    final isApproved = random.nextDouble() < approvalRate;

    if (isApproved) {
      final riskScore = (1 - biometricConfidence) * random.nextDouble();
      return RiskAssessmentResult(riskScore: riskScore, riskFactors: const []);
    }

    final riskScore = riskThreshold + random.nextDouble() * (1 - riskThreshold);
    return RiskAssessmentResult(
      riskScore: riskScore,
      riskFactors: const [RiskFactor.lowConfidenceScore],
    );
  }
}
