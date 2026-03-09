// lib/game/components/player_sprite.dart
import 'dart:async';
import 'package:flame/components.dart';

class PlayerSprite extends PositionComponent {
  late SpriteComponent _sprite;

  @override
  Future<void> onLoad() async {
    size = Vector2(100, 100);
    _sprite = SpriteComponent(
      sprite: await Sprite.load('player/player.png'),
      size: size,
    );
    add(_sprite);
  }

  Future<void> attackAnimation() async {
    // Simple bash animation: move forward then back
    final startPos = position.clone();
    position.x += 30; // Lunge forward
    await Future.delayed(const Duration(milliseconds: 200));
    position.setFrom(startPos); // Return
  }

  Future<void> potionAnimation() async {
    // Simple scale bounce animation
    final startScale = scale.clone();
    scale.setValues(1.2, 1.2);
    await Future.delayed(const Duration(milliseconds: 300));
    scale.setFrom(startScale);
  }
}
