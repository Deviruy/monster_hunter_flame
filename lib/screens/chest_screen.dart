// lib/screens/chest_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/game_state.dart';

class ChestScreen extends StatelessWidget {
  const ChestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final inventory = Provider.of<GameState>(context).player.inventory;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Item Chest'),
      ),
      body: inventory.isEmpty
          ? const Center(child: Text('Your chest is empty.'))
          : ListView.builder(
              itemCount: inventory.length,
              itemBuilder: (context, index) {
                final material = inventory.keys.elementAt(index);
                final count = inventory[material]!;
                return ListTile(
                  leading: Text(material.icon, style: const TextStyle(fontSize: 24)),
                  title: Text(material.name),
                  trailing: Text('x$count', style: const TextStyle(fontSize: 18)),
                );
              },
            ),
    );
  }
}
