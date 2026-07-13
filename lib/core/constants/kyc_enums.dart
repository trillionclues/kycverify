enum BiometricType {face, fingerprint, iris}

enum RiskFactor {
  watchListHit,
  pepMatch,
  sanctionsMatch,
  lowConfidenceScore,
  identityMismatch
}

enum Tier {basic, enhanced}