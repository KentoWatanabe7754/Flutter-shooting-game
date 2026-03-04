import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class BulletComponent extends PositionComponent with CollisionCallbacks {
  static final _paint = Paint()..color = Colors.yellow;
  final double speed = 500;

  BulletComponent({required Vector2 position})
      : super(position: position, size: Vector2(10, 20), anchor: Anchor.center);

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
    position.y -= speed * dt;
    if (position.y < -height) {
      removeFromParent();
    }
  }
}
