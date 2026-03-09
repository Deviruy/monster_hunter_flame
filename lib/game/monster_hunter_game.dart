// lib/game/monster_hunter_game.dart
import 'dart:async';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../state/game_state.dart';
import 'components/player_sprite.dart';
import 'components/monster_sprite.dart';
import 'components/damage_text.dart';

class MonsterHunterGame extends FlameGame {
  final GameState gameState;
  late PlayerSprite playerSprite;
  late MonsterSprite monsterSprite;

  bool _isPlayerTurn = true;
  bool get isPlayerTurn => _isPlayerTurn;

  bool _combatEnded = false;

  MonsterHunterGame({required this.gameState});

  @override
  Color backgroundColor() => const Color(0xFF222222);

  @override
  Future<void> onLoad() async {
    // Add player
    playerSprite = PlayerSprite()
      ..position = Vector2(size.x * 0.2, size.y * 0.5)
      ..anchor = Anchor.center;
    add(playerSprite);

    // Add monster
    final monster = gameState.currentHunt;
    if (monster != null) {
      monsterSprite = MonsterSprite(spritePath: monster.spritePath)
        ..position = Vector2(size.x * 0.8, size.y * 0.5)
        ..anchor = Anchor.center;
      add(monsterSprite);
    }
  }

  void _checkCombatEnd() {
    if (_combatEnded) return;

    final player = gameState.player;
    final monster = gameState.currentHunt;

    if (monster == null) return;

    if (monster.isDead) {
      _combatEnded = true;
      overlays.add('Rewards');
    } else if (player.isDead) {
      _combatEnded = true;
      overlays.add('Defeat');
    }
  }

  Future<void> playerAttack() async {
    if (!_isPlayerTurn || _combatEnded || gameState.currentHunt == null) return;
    _isPlayerTurn = false;

    final weapon = gameState.player.equippedWeapon;
    final monster = gameState.currentHunt!;

    // Animate attack
    await playerSprite.attackAnimation();

    // Apply damage
    monster.takeDamage(weapon.attack);
    add(DamageText(
      text: '${weapon.attack}',
      position: monsterSprite.position.clone()..y -= 50,
      color: Colors.white,
    ));

    gameState.combatUpdated();
    _checkCombatEnd();

    if (!_combatEnded) {
      // Monster's turn after a short delay
      Future.delayed(const Duration(seconds: 1), _monsterTurn);
    }
  }

  Future<void> playerPotion() async {
    if (!_isPlayerTurn || _combatEnded || gameState.player.potions <= 0) return;
    _isPlayerTurn = false;

    // Heal player
    gameState.player.heal();
    
    // Animate potion
    await playerSprite.potionAnimation();
    add(DamageText(
      text: '+30',
      position: playerSprite.position.clone()..y -= 50,
      color: Colors.green,
    ));

    gameState.combatUpdated();

    // Monster's turn after a short delay
    Future.delayed(const Duration(seconds: 1), _monsterTurn);
  }

  Future<void> _monsterTurn() async {
    if (_combatEnded || gameState.currentHunt == null) return;

    final monster = gameState.currentHunt!;
    
    // Animate attack
    await monsterSprite.attackAnimation();

    // Apply damage to player
    gameState.player.takeDamage(monster.attack);
    add(DamageText(
      text: '${monster.attack}',
      position: playerSprite.position.clone()..y -= 50,
      color: Colors.red,
    ));

    gameState.combatUpdated();
    _checkCombatEnd();

    if (!_combatEnded) {
      _isPlayerTurn = true;
      gameState.combatUpdated(); // Update UI buttons
    }
  }
}
