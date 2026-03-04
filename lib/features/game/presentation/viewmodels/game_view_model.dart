import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/get_high_score.dart';
import '../../domain/usecases/save_high_score.dart';
import '../../data/datasources/score_local_data_source.dart';
import '../../data/repositories/score_repository_impl.dart';
import 'game_state.dart';

// Providers
final scoreLocalDataSourceProvider = Provider<ScoreLocalDataSource>((ref) {
  return ScoreLocalDataSource();
});

final scoreRepositoryProvider = Provider<ScoreRepositoryImpl>((ref) {
  return ScoreRepositoryImpl(ref.watch(scoreLocalDataSourceProvider));
});

final getHighScoreProvider = Provider<GetHighScore>((ref) {
  return GetHighScore(ref.watch(scoreRepositoryProvider));
});

final saveHighScoreProvider = Provider<SaveHighScore>((ref) {
  return SaveHighScore(ref.watch(scoreRepositoryProvider));
});

final gameViewModelProvider = AsyncNotifierProvider<GameViewModel, GameState>(() {
  return GameViewModel();
});

// ViewModel
class GameViewModel extends AsyncNotifier<GameState> {
  @override
  FutureOr<GameState> build() async {
    final highScore = await ref.read(getHighScoreProvider).call();
    return GameState(highScore: highScore);
  }

  void startGame() {
    if (state.value == null) return;
    state = AsyncData(state.value!.copyWith(
      isPlaying: true,
      isGameOver: false,
      currentScore: 0,
    ));
  }

  void addScore(int points) {
    if (state.value == null) return;
    final newScore = state.value!.currentScore + points;
    state = AsyncData(state.value!.copyWith(currentScore: newScore));
  }

  Future<void> gameOver() async {
    if (state.value == null) return;
    final currentScore = state.value!.currentScore;
    
    // Save High Score
    await ref.read(saveHighScoreProvider).call(currentScore);
    
    // Refresh High Score
    final newHighScore = await ref.read(getHighScoreProvider).call();
    
    state = AsyncData(state.value!.copyWith(
      isPlaying: false,
      isGameOver: true,
      highScore: newHighScore,
    ));
  }
}
