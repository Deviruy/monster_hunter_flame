// lib/state/game_state.dart
import 'package:flutter/foundation.dart';
import '../models/models.dart';

class GameState extends ChangeNotifier {
  final Player player = Player();
  
  bool debugMode = false;

  void toggleDebugMode() {
    debugMode = !debugMode;
    notifyListeners();
  }

  // Computed list of available weapons to craft or equip
  List<Weapon> get availableWeapons {
    return Weapons.allWeapons.where((w) {
      if (w.upgradedFromId == null) return true; // Base weapon
      return player.ownedWeaponIds.contains(w.upgradedFromId); // Prerequisite owned
    }).toList();
  }

  // The monster currently being hunted
  Monster? currentHunt;
  
  // Possible monsters
  final List<Monster Function()> spawns = Monsters.allInitialSpawns;

  void startHunt(Monster monster) {
    currentHunt = monster;
    if (debugMode) {
      // Halve HP if debug mode is active
      int halfHp = (monster.maxHp / 2).floor();
      monster.currentHp = halfHp;
      // We assume maxHp is intended to be the visual max for the combat screen
      // so we leave maxHp alone but the monster just starts off at 50%
      // OR we can change maxHP if we want but since maxHP is final we cannot.
      // So starting at 50% current HP is a good way to halve the fight time.
    }
    player.resetForHunt();
    notifyListeners();
  }

  void endHunt(bool victory) {
    if (victory && currentHunt != null) {
      player.addLoot(currentHunt!.drops);
    }
    currentHunt = null;
    notifyListeners();
  }

  void craftWeapon(Weapon weapon) {
    if (player.canCraft(weapon)) {
      player.craft(weapon);
      notifyListeners();
    }
  }

  void equipWeapon(Weapon weapon) {
    player.equip(weapon);
    notifyListeners();
  }

  // Notifies the UI about potential health or potion changes mid-combat
  void combatUpdated() {
    notifyListeners();
  }
}
