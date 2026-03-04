import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_state.freezed.dart';

@freezed
abstract class GameState with _$GameState {
  const factory GameState({
    @Default(0) int currentScore,
    @Default(0) int highScore,
    @Default(false) bool isGameOver,
    @Default(false) bool isPlaying,
  }) = _GameState;
}
