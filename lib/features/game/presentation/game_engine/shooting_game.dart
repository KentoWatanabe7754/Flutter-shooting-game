import 'dart:async';
import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'components/bullet_component.dart';
import 'components/enemy_component.dart';
import 'components/player_component.dart';

class ShootingGame extends FlameGame with HasCollisionDetection, TapCallbacks {
  final void Function(int) onScoreChanged;
  final VoidCallback onGameOver;
  
  late PlayerComponent _player;
  Timer? _enemySpawner;
  
  ShootingGame({required this.onScoreChanged, required this.onGameOver});

  @override
  Future<void> onLoad() async {
    _player = PlayerComponent()..position = Vector2(size.x / 2, size.y - 100);
    add(_player);
    
    _startSpawner();
  }
  
  void _startSpawner() {
    _enemySpawner?.cancel();
    _enemySpawner = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (paused) return;
      final x = Random().nextDouble() * (size.x - 40) + 20;
      add(EnemyComponent(position: Vector2(x, -50)));
    });
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (paused) return; 
    add(BulletComponent(position: _player.position.clone()..y -= 30));
  }

  void addScore(int points) {
    onScoreChanged(points);
  }

  void gameOver() {
    pauseEngine();
    _enemySpawner?.cancel();
    onGameOver();
  }
  
  void restart() {
    children.whereType<EnemyComponent>().forEach((e) => e.removeFromParent());
    children.whereType<BulletComponent>().forEach((e) => e.removeFromParent());
    _player.position = Vector2(size.x / 2, size.y - 100);
    resumeEngine();
    _startSpawner();
  }
  
  @override
  void onRemove() {
    _enemySpawner?.cancel();
    super.onRemove();
  }
}
