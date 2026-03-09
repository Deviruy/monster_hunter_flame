// lib/screens/village_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/game_state.dart';
import 'equipment_screen.dart';
import 'chest_screen.dart';
import 'mission_selection_screen.dart';

class VillageScreen extends StatelessWidget {
  const VillageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Village Hub'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home, size: 100, color: Colors.brown),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
                textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MissionSelectionScreen()),
                );
              },
              child: const Text('Hunt'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
                textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EquipmentScreen()),
                );
              },
              child: const Text('Equipment'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
                textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChestScreen()),
                );
              },
              child: const Text('Chest'),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 300,
              child: Consumer<GameState>(
                builder: (context, gameState, child) {
                  return SwitchListTile(
                    title: const Text('Debug Mode\n(50% Monster HP)'),
                    value: gameState.debugMode,
                    onChanged: (value) => gameState.toggleDebugMode(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
