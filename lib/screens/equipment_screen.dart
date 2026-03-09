// lib/screens/equipment_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/game_state.dart';
import '../models/models.dart';

class EquipmentScreen extends StatelessWidget {
  const EquipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);
    final player = gameState.player;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment & Crafting'),
      ),
      body: ListView.builder(
        itemCount: gameState.availableWeapons.length,
        itemBuilder: (context, index) {
          final weapon = gameState.availableWeapons[index];
          final isOwned = player.ownedWeaponIds.contains(weapon.id);
          final isEquipped = player.equippedWeapon == weapon;
          final canCraft = player.canCraft(weapon);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(weapon.iconPath, width: 40, height: 40),
                          const SizedBox(width: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                weapon.name,
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              if (weapon.upgradedFromId != null)
                                Text(
                                  'Evolves from: ${Weapons.allWeapons.firstWhere((w) => w.id == weapon.upgradedFromId).name}',
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                            ],
                          ),
                        ],
                      ),
                      if (isEquipped)
                        const Chip(
                            label: Text('Equipped'),
                            backgroundColor: Colors.green)
                      else if (isOwned)
                        ElevatedButton(
                          onPressed: () => gameState.equipWeapon(weapon),
                          child: const Text('Equip'),
                        )
                      else
                        ElevatedButton(
                          onPressed: canCraft
                              ? () => gameState.craftWeapon(weapon)
                              : null,
                          child: const Text('Craft'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Attack: ${weapon.attack} | Speed: ${weapon.speed.name}'),
                  if (weapon.defenseBonus) const Text('Has Defense Bonus'),
                  const SizedBox(height: 8),
                  if (!isOwned && weapon.craftingCost.isNotEmpty) ...[
                    const Text('Requires:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    ...weapon.craftingCost.entries.map((entry) {
                      final material = entry.key;
                      final requiredCount = entry.value;
                      final currentCount = player.inventory[material] ?? 0;
                      final hasEnough = currentCount >= requiredCount;
                      return Text(
                        '${material.icon} ${material.name}: $currentCount / $requiredCount',
                        style: TextStyle(
                            color: hasEnough ? Colors.green : Colors.red),
                      );
                    }),
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
