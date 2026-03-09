// lib/screens/combat_screen.dart
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/game_state.dart';
import '../game/monster_hunter_game.dart';

class CombatScreen extends StatefulWidget {
  const CombatScreen({super.key});

  @override
  State<CombatScreen> createState() => _CombatScreenState();
}

class _CombatScreenState extends State<CombatScreen> {
  late MonsterHunterGame _game;

  @override
  void initState() {
    super.initState();
    final gameState = Provider.of<GameState>(context, listen: false);
    _game = MonsterHunterGame(gameState: gameState);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hunt in Progress'),
        automaticallyImplyLeading: false, // Prevents accidental back presses
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Game Area occupying most of the screen
            Expanded(
              child: GameWidget(
                game: _game,
                // Passing a context provider allows us to use Flutter Overlays easily.
                overlayBuilderMap: {
                  'Rewards': (context, game) {
                    return _buildRewardOverlay(context);
                  },
                  'Defeat': (context, game) {
                    return _buildDefeatOverlay(context);
                  }
                },
              ),
            ),
            // UI Overlay for player stats and actions
            Consumer<GameState>(
              builder: (context, state, child) {
                final player = state.player;
                final monster = state.currentHunt;
                if (monster == null) return const SizedBox.shrink();

                return Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.black54,
                  child: Column(
                    children: [
                      // Status bars
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Hunter: ${player.currentHp} / ${player.maxHp} HP'),
                              Text('Potions: ${player.potions} (Heal 30)'),
                              Text('Equipped: ${player.equippedWeapon.name}'),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('${monster.name}: ${monster.currentHp} / ${monster.maxHp} HP'),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Actions
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            icon: const Icon(Icons.colorize), // Sword-like
                            label: const Text('Attack'),
                            onPressed: _game.isPlayerTurn
                                ? () => _game.playerAttack()
                                : null,
                          ),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.local_drink), // Potion
                            label: const Text('Potion'),
                            onPressed: _game.isPlayerTurn && player.potions > 0
                                ? () => _game.playerPotion()
                                : null,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardOverlay(BuildContext context) {
    final gameState = Provider.of<GameState>(context, listen: false);
    final drops = gameState.currentHunt?.drops ?? [];

    return Center(
      child: Card(
        color: Colors.grey[900],
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('HUNT COMPLETE!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
              const SizedBox(height: 16),
              const Text('Rewards:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 8),
              ...drops.map((drop) => Text('${drop.icon} ${drop.name}')),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  gameState.endHunt(true);
                  Navigator.pop(context); // Go back to village
                },
                child: const Text('Collect Rewards & Return to Village'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDefeatOverlay(BuildContext context) {
    final gameState = Provider.of<GameState>(context, listen: false);

    return Center(
      child: Card(
        color: Colors.grey[900],
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('YOU DIED', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),
              const SizedBox(height: 16),
              const Text('The monster overpowered you...'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  gameState.endHunt(false); // No rewards
                  Navigator.pop(context); // Go back to village
                },
                child: const Text('Return to Village'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
