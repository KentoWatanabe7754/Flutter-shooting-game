import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../shooting_game.dart';

class PlayerComponent extends PositionComponent with DragCallbacks, HasGameRef {
  static final _paint = Paint()..color = Colors.blue;

  PlayerComponent() : super(size: Vector2(50, 50), anchor: Anchor.center);

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), _paint);
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    position += event.localDelta;
    // Clamp inside screen
    position.x = position.x.clamp(width / 2, (gameRef as FlameGame).size.x - width / 2);
    position.y = position.y.clamp(height / 2, (gameRef as FlameGame).size.y - height / 2);
  }
}
