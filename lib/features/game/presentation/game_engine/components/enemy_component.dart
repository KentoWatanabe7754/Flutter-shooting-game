import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'bullet_component.dart';
import 'player_component.dart';
import '../shooting_game.dart';

class EnemyComponent extends PositionComponent with CollisionCallbacks, HasGameRef<ShootingGame> {
  static final _paint = Paint()..color = Colors.red;
  final double speed = 200;

  EnemyComponent({required Vector2 position})
      : super(position: position, size: Vector2(40, 40), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), _paint);
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y += speed * dt;
    if (position.y > gameRef.size.y + height) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is BulletComponent) {
      removeFromParent();
      other.removeFromParent();
      gameRef.addScore(100);
    } else if (other is PlayerComponent) {
      gameRef.gameOver();
    }
  }
}
