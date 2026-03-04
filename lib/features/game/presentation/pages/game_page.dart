import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../game_engine/shooting_game.dart';
import '../viewmodels/game_view_model.dart';

class GamePage extends ConsumerStatefulWidget {
  const GamePage({super.key});

  @override
  ConsumerState<GamePage> createState() => _GamePageState();
}

class _GamePageState extends ConsumerState<GamePage> {
  ShootingGame? _game;

  @override
  void initState() {
    super.initState();
    // Initialize game later or here
  }

  void _initGame() {
    _game = ShootingGame(
      onScoreChanged: (points) {
        ref.read(gameViewModelProvider.notifier).addScore(points);
      },
      onGameOver: () {
        ref.read(gameViewModelProvider.notifier).gameOver();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameState = ref.watch(gameViewModelProvider);

    return Scaffold(
      body: Stack(
        children: [
          // Game Layer
          if (_game == null)
             const Center(child: CircularProgressIndicator())
          else
             GameWidget(game: _game!),

          // UI Layer
          gameState.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text('Error: $err')),
            data: (state) {
              if (_game == null) {
                  _initGame(); 
                  // Trigger rebuild to show game? 
                  // Side effect in build is bad. 
                  // Better to init in initState or provider listener.
                  // But we need ref.read.
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                      setState(() {});
                  });
              }
              
              return Stack(
                children: [
                  // Score
                  Positioned(
                    top: 50,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Score: ${state.currentScore}', 
                          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                        Text('High Score: ${state.highScore}',
                          style: const TextStyle(color: Colors.white70, fontSize: 16)),
                      ],
                    ),
                  ),

                  // Start / Game Over Overlay
                  if (!state.isPlaying)
                    Container(
                      color: Colors.black54,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(state.isGameOver ? 'GAME OVER' : 'SHOOTING GAME',
                                style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                ref.read(gameViewModelProvider.notifier).startGame();
                                _game?.restart();
                              },
                              child: Text(state.isGameOver ? 'RETRY' : 'START'),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
