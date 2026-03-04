import '../entities/score.dart';

abstract class ScoreRepository {
  Future<void> saveHighScore(int score);
  Future<int> getHighScore();
}
