// lib/game/components/damage_text.dart
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class DamageText extends TextComponent {
  double _lifeTime = 0;
  static const double _maxLifeTime = 1.0;

  DamageText({
    required String text,
    required Vector2 position,
    required Color color,
  }) : super(
          text: text,
          position: position,
          anchor: Anchor.center,
          textRenderer: TextPaint(
            style: TextStyle(
              fontSize: 24,
              color: color,
              fontWeight: FontWeight.bold,
              shadows: const [
                Shadow(color: Colors.black, blurRadius: 2, offset: Offset(1, 1))
              ],
            ),
          ),
        );

  @override
  void update(double dt) {
    super.update(dt);
    _lifeTime += dt;
    
    // Float upwards
    position.y -= 50 * dt;

    if (_lifeTime > _maxLifeTime) {
      removeFromParent();
    }
  }
}
