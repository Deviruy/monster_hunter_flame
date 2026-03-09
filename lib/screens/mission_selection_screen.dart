// lib/screens/mission_selection_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/game_state.dart';
import 'combat_screen.dart';

class MissionSelectionScreen extends StatelessWidget {
  const MissionSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Mission'),
      ),
      body: ListView.builder(
        itemCount: gameState.spawns.length,
        itemBuilder: (context, index) {
          final monsterFactory = gameState.spawns[index];
          // Create dummy instance just to show stats
          final monster = monsterFactory(); 

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text('Hunt ${monster.name}'),
              subtitle: Text('HP: ${monster.maxHp} | Attack: ${monster.attack}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Instantiate the real monster for the hunt
                gameState.startHunt(monsterFactory());
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const CombatScreen()),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
