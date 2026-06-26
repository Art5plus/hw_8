import 'game_character.dart';
import 'super_ability.dart';
import 'hero.dart';
import 'rpg_game.dart';

class Boss extends GameCharacter {
  SuperAbility? defence;
  bool isStunned = false;

  Boss(super.name, super.health, super.damage);

  void attack(List<Hero> heroes) {
    Golem? golem;
    for (var hero in heroes) {
      if (hero is Golem && hero.isAlive()) {
        golem = hero;
        break;
      }
    }

    int damageToGolem = (golem != null) ? (damage ~/ 5) : 0;

    for (var hero in heroes) {
      if (hero.isAlive()) {
        
        if (hero is Lucky) {
          if (RpgGame.random.nextInt(100) < 25) {
            print('Lucky ${hero.name} dodged the attack!');
            continue;
          }
        }

        if (hero is Berserk && defence != SuperAbility.blockAndRevert) {
          int blocked = (RpgGame.random.nextInt(2) + 1) * 5;
          hero.blockedDamage = blocked;
          hero.health -= (damage - blocked);
        } else if (hero is Golem) {
          hero.health -= damage;
        } else {
          hero.health -= (damage - damageToGolem);
          
          if (golem != null && golem.isAlive()) {
            golem.health -= damageToGolem;
          }
        }
      }
    }
  }

  void chooseDefence() {
    List<SuperAbility> variants = SuperAbility.values;
    int randomIndex = RpgGame.random.nextInt(variants.length);
    defence = variants[randomIndex];
  }

  @override
  String toString() {
    return '${super.toString()} defence: ${defence?.name ?? 'No Defence'}';
  }
}