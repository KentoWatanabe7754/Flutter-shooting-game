import '../repositories/score_repository.dart';

class SaveHighScore {
  final ScoreRepository repository;

  SaveHighScore(this.repository);

  Future<void> call(int score) async {
    await repository.saveHighScore(score);
  }
}
