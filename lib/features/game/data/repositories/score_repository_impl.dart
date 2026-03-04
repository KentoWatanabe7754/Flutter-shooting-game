import '../../domain/repositories/score_repository.dart';
import '../datasources/score_local_data_source.dart';

class ScoreRepositoryImpl implements ScoreRepository {
  final ScoreLocalDataSource dataSource;

  ScoreRepositoryImpl(this.dataSource);

  @override
  Future<int> getHighScore() async {
    return await dataSource.getHighScore();
  }

  @override
  Future<void> saveHighScore(int score) async {
    await dataSource.saveHighScore(score);
  }
}
