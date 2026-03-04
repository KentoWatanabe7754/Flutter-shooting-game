import '../repositories/score_repository.dart';

class GetHighScore {
  final ScoreRepository repository;

  GetHighScore(this.repository);

  Future<int> call() async {
    return await repository.getHighScore();
  }
}
