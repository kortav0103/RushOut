import '../../core/error/exceptions.dart';
import '../entities/leaderboard_entry.dart';
import '../entities/move.dart';
import '../repositories/daily_challenge_repository.dart';

class SubmitScore {
  final DailyChallengeRepository dailyRepository;

  const SubmitScore(this.dailyRepository);

  Future<DailyChallenge> call({
    required String playerName,
    required String challengeDate,
    required List<Move> moveHistory,
  }) {
    if (moveHistory.isEmpty) {
      throw const ServerException(
        'Verified move history is required to submit a Daily Challenge score.',
      );
    }

    final daily = dailyRepository;
    if (daily is VerifiedDailyChallengeRepository) {
      return daily.submitVerifiedScore(
        playerName: playerName,
        challengeDate: challengeDate,
        moveHistory: moveHistory,
      );
    }

    throw const ServerException(
      'Score submission requires a verified Daily Challenge repository.',
    );
  }
}
