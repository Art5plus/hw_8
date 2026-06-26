import 'game_character.dart';
import 'super_ability.dart';
import 'boss.dart';
import 'rpg_game.dart';

abstract class Hero extends GameCharacter {
  SuperAbility ability;
  Hero(super.name, super.health, super.damage, this.ability);

  void attack(Boss boss) {
    boss.health -= damage;
  }

  void applySuperPower(Boss boss, List<Hero> heroes);
}

class Warrior extends Hero {
  Warrior(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.criticalDamage);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    int crit = damage * (RpgGame.random.nextInt(5) + 2); // 2,3,4,5,6
    boss.health -= crit;
    print('Warrior $name hits critically $crit');
  }
}

class Magic extends Hero {
  Magic(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.boost);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    if (RpgGame.roundNumber <= 4) {
      int boost = RpgGame.random.nextInt(11) + 5;
      for (Hero hero in heroes) {
        if (hero.health > 0 && hero != this) {
          hero.damage += boost;
        }
      }
      print('Magic boost his team on $boost damage!');
    }
  }
}

class Berserk extends Hero {
  int blockedDamage = 0;
  Berserk(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.blockAndRevert);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    boss.health -= blockedDamage;
    print('Berserk $name reverted $blockedDamage');
  }
}

class Medic extends Hero {
  int healPoints;
  Medic(String name, int health, int damage, this.healPoints)
    : super(name, health, damage, SuperAbility.heal);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    for (Hero hero in heroes) {
      if (hero.isAlive() && this != hero) {
        hero.health += healPoints;
      }
    }
  }
}

class Golem extends Hero {
  int blockDamage = 0;
  Golem(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.bloackingDamage);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {}
}

class Lucky extends Hero {
  Lucky(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.dodge);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {}
}

class Witcher extends Hero {
  bool hasResurrected = false;

  Witcher(String name, int health, int damage)
    : super(name, health, damage, SuperAbility.arise);

  @override
  void applySuperPower(Boss boss, List<Hero> heroes) {
    if (this.health <= 0 || hasResurrected) {
      return;
    }

    for (Hero hero in heroes) {
      if (!hero.isAlive() && hero != this) {
        hero.health = this.health;
        this.health = 0;
        hasResurrected = true;

        print('Witcher sacrificed himself to resurrect ${hero.name}');
        break;
      }
    }
  }
}
class Thor extends Hero {
  Thor(String name, int health, int damage)
      : super(name, health, damage, SuperAbility.stun);
      
        @override
        void applySuperPower(Boss boss, List<Hero> heroes) {
        if (RpgGame.random.nextBool()) {
      boss.isStunned = true;
      print('Thor $name stunned the boss!');
    }
        }
}