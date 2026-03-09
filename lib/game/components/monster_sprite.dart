// lib/game/components/monster_sprite.dart
import 'dart:async';
import 'package:flame/components.dart';

class MonsterSprite extends PositionComponent {
  final String spritePath;
  late SpriteComponent _sprite;

  MonsterSprite({required this.spritePath});

  @override
  Future<void> onLoad() async {
    size = Vector2(120, 120);
    _sprite = SpriteComponent(
      sprite: await Sprite.load(spritePath),
      size: size,
    );
    add(_sprite);
  }

  Future<void> attackAnimation() async {
    // Simple bash animation: move forward (left) then back
    final startPos = position.clone();
    position.x -= 40; // Lunge forward (left towards player)
    await Future.delayed(const Duration(milliseconds: 200));
    position.setFrom(startPos); // Return
  }
}
