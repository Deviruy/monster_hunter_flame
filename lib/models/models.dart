// lib/models/models.dart

enum ItemType { bone, scale, shell, hide }

class MaterialItem {
  final String name;
  final ItemType type;
  final String icon; // Using emoji strings for simplicity

  const MaterialItem({
    required this.name,
    required this.type,
    required this.icon,
  });
}

// Predefined materials
class Materials {
  static const velocidromeBone =
      MaterialItem(name: 'Velocidrome Bone', type: ItemType.bone, icon: '🦴');
  static const velocidromeScale =
      MaterialItem(name: 'Velocidrome Scale', type: ItemType.scale, icon: '🪶');
  static const bulldromeHide =
      MaterialItem(name: 'Bulldrome Hide', type: ItemType.hide, icon: '🐗');
  static const bulldromeBone =
      MaterialItem(name: 'Bulldrome Bone', type: ItemType.bone, icon: '🦴');
  static const kutKuShell =
      MaterialItem(name: 'Kut-Ku Shell', type: ItemType.shell, icon: '🔥');
  static const kutKuBone =
      MaterialItem(name: 'Kut-Ku Bone', type: ItemType.bone, icon: '🦴');
  static const kutKuEar =
      MaterialItem(name: 'Kut-Ku Ear', type: ItemType.scale, icon: '🪶');
}

enum WeaponType { swordAndShield, longSword, hammer }

enum Speed { slow, medium, fast }

class Weapon {
  final String id;
  final String? upgradedFromId;
  final String name;
  final WeaponType type;
  final int attack;
  final Speed speed;
  final bool defenseBonus;
  final String iconPath;

  // Upgrades: Materials required to craft/upgrade this weapon
  final Map<MaterialItem, int> craftingCost;

  const Weapon({
    required this.id,
    this.upgradedFromId,
    required this.name,
    required this.type,
    required this.attack,
    required this.speed,
    required this.defenseBonus,
    required this.iconPath,
    this.craftingCost = const {},
  });
}

// Predefined weapons
class Weapons {
  // --- Sword and Shield ---
  static const ironSword = Weapon(
    id: 'sns_1',
    name: 'Iron Sword',
    type: WeaponType.swordAndShield,
    attack: 12,
    speed: Speed.fast,
    defenseBonus: true,
    iconPath: 'assets/images/weapons/sword and shield.png',
  );

  static const chiefKris = Weapon(
    id: 'sns_2',
    upgradedFromId: 'sns_1',
    name: 'Chief Kris',
    type: WeaponType.swordAndShield,
    attack: 16,
    speed: Speed.fast,
    defenseBonus: true,
    iconPath: 'assets/images/weapons/sword and shield.png',
    craftingCost: {
      Materials.velocidromeBone: 2,
      Materials.velocidromeScale: 1,
    },
  );

  static const redSaber = Weapon(
    id: 'sns_3',
    upgradedFromId: 'sns_2',
    name: 'Red Saber',
    type: WeaponType.swordAndShield,
    attack: 22,
    speed: Speed.fast,
    defenseBonus: true,
    iconPath: 'assets/images/weapons/sword and shield.png',
    craftingCost: {
      Materials.kutKuShell: 3,
      Materials.kutKuBone: 2,
    },
  );

  // --- Long Sword ---
  static const boneKatana = Weapon(
    id: 'ls_1',
    name: 'Bone Katana',
    type: WeaponType.longSword,
    attack: 16,
    speed: Speed.medium,
    defenseBonus: false,
    iconPath: 'assets/images/weapons/long sword.png',
    craftingCost: {
      Materials.velocidromeBone: 3,
    },
  );

  static const eagerCleaver = Weapon(
    id: 'ls_2',
    upgradedFromId: 'ls_1',
    name: 'Eager Cleaver',
    type: WeaponType.longSword,
    attack: 20,
    speed: Speed.medium,
    defenseBonus: false,
    iconPath: 'assets/images/weapons/long sword.png',
    craftingCost: {
      Materials.bulldromeHide: 2,
      Materials.bulldromeBone: 2,
    },
  );

  static const blangoDestroyer = Weapon(
    id: 'ls_3',
    upgradedFromId: 'ls_2',
    name: 'Blango Destroyer',
    type: WeaponType.longSword,
    attack: 26,
    speed: Speed.medium,
    defenseBonus: false,
    iconPath: 'assets/images/weapons/long sword.png',
    craftingCost: {
      Materials.kutKuShell: 2,
      Materials.kutKuEar: 3,
    },
  );

  // --- Hammer ---
  static const boneHammer = Weapon(
    id: 'ham_1',
    name: 'Bone Hammer',
    type: WeaponType.hammer,
    attack: 20,
    speed: Speed.slow,
    defenseBonus: false,
    iconPath: 'assets/images/weapons/hammer.png',
    craftingCost: {
      Materials.bulldromeBone: 3,
    },
  );

  static const cyclicHammer = Weapon(
    id: 'ham_2',
    upgradedFromId: 'ham_1',
    name: 'Cyclic Hammer',
    type: WeaponType.hammer,
    attack: 26,
    speed: Speed.slow,
    defenseBonus: false,
    iconPath: 'assets/images/weapons/hammer.png',
    craftingCost: {
      Materials.kutKuBone: 2,
      Materials.kutKuShell: 1,
    },
  );

  static const kutKuJaw = Weapon(
    id: 'ham_3',
    upgradedFromId: 'ham_2',
    name: 'Kut-Ku Jaw',
    type: WeaponType.hammer,
    attack: 34,
    speed: Speed.slow,
    defenseBonus: false,
    iconPath: 'assets/images/weapons/hammer.png',
    craftingCost: {
      Materials.kutKuEar: 4,
      Materials.kutKuBone: 4,
    },
  );

  static const List<Weapon> allWeapons = [
    ironSword,
    chiefKris,
    redSaber,
    boneKatana,
    eagerCleaver,
    blangoDestroyer,
    boneHammer,
    cyclicHammer,
    kutKuJaw,
  ];
}

class Monster {
  final String name;
  final int maxHp;
  int currentHp;
  final int attack;
  final Speed speed;
  final List<MaterialItem> drops;
  final String spritePath;

  Monster({
    required this.name,
    required this.maxHp,
    required this.attack,
    required this.speed,
    required this.drops,
    required this.spritePath,
  }) : currentHp = maxHp;

  bool get isDead => currentHp <= 0;

  void takeDamage(int amount) {
    currentHp -= amount;
    if (currentHp < 0) currentHp = 0;
  }
}

// Predefined Monsters Factory
class Monsters {
  static Monster velocidrome() => Monster(
        name: 'Velocidrome',
        maxHp: 60,
        attack: 8,
        speed: Speed.fast,
        drops: [Materials.velocidromeBone, Materials.velocidromeScale],
        spritePath: 'monsters/velocidrome.png',
      );

  static Monster bulldrome() => Monster(
        name: 'Bulldrome',
        maxHp: 90,
        attack: 12,
        speed: Speed.medium,
        drops: [Materials.bulldromeHide, Materials.bulldromeBone],
        spritePath: 'monsters/bulldrome.png',
      );

  static Monster yianKutKu() => Monster(
        name: 'Yian Kut-Ku',
        maxHp: 120,
        attack: 15,
        speed: Speed.medium,
        drops: [Materials.kutKuShell, Materials.kutKuBone, Materials.kutKuEar],
        spritePath: 'monsters/kut ku.png',
      );

  static List<Monster Function()> get allInitialSpawns => [
        velocidrome,
        bulldrome,
        yianKutKu,
      ];
}

class Player {
  int maxHp = 100;
  int currentHp = 100;
  int potions = 10;
  Weapon equippedWeapon = Weapons.ironSword;

  // Stored inventory <Item, Count>
  Map<MaterialItem, int> inventory = {};

  // Owned weapon IDs
  Set<String> ownedWeaponIds = {Weapons.ironSword.id};

  bool get isDead => currentHp <= 0;

  void resetForHunt() {
    currentHp = maxHp;
    potions = 10;
  }

  void heal() {
    if (potions > 0) {
      potions--;
      currentHp += 30;
      if (currentHp > maxHp) currentHp = maxHp;
    }
  }

  void takeDamage(int amount) {
    // Basic defense calculation if sword and shield is equipped
    // We could reduce incoming damage, but for simplicity we'll just apply raw damage for now
    // Or we could say defense bonus reduces damage by 2
    int actualDamage = amount;
    if (equippedWeapon.defenseBonus) {
      actualDamage = (actualDamage * 0.8).toInt(); // 20% damage reduction
    }
    currentHp -= actualDamage;
    if (currentHp < 0) currentHp = 0;
  }

  void addLoot(List<MaterialItem> drops) {
    for (var drop in drops) {
      inventory[drop] = (inventory[drop] ?? 0) + 1;
    }
  }

  bool canCraft(Weapon weapon) {
    if (ownedWeaponIds.contains(weapon.id)) return false; // Already own it
    
    // Check if prerequisite is owned
    if (weapon.upgradedFromId != null && !ownedWeaponIds.contains(weapon.upgradedFromId)) {
      return false;
    }

    for (var requirement in weapon.craftingCost.entries) {
      int have = inventory[requirement.key] ?? 0;
      if (have < requirement.value) {
        return false;
      }
    }
    return true;
  }

  void craft(Weapon weapon) {
    if (canCraft(weapon)) {
      // Deduct materials
      for (var requirement in weapon.craftingCost.entries) {
        inventory[requirement.key] = inventory[requirement.key]! - requirement.value;
      }
      ownedWeaponIds.add(weapon.id);
    }
  }

  void equip(Weapon weapon) {
    if (ownedWeaponIds.contains(weapon.id)) {
      equippedWeapon = weapon;
    }
  }
}
