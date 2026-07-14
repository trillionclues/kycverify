sealed class KycApiError {
  const KycApiError();
}

class IdentityNotFound extends KycApiError {
  const IdentityNotFound();
}

class WatchlistHit extends KycApiError {
  const WatchlistHit();
}

class LowConfidenceScore extends KycApiError {
  final double score;
  const LowConfidenceScore(this.score);
}