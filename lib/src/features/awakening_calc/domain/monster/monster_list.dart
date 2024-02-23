import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/datas/monsters_datas.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster_sorts.dart';

part 'monster_list.g.dart';

@riverpod
class MonsterList extends _$MonsterList {
  @override
  List<Monster> build() {
    return [];
  }

  void addMonsters(List<Monster> newMonsters) {
    final stateCopy = state;
    for (final newMonster in newMonsters) {
      if (newMonster.naturalStars != 5 ||
          (newMonster.naturalStars == 5 && !stateCopy.contains(newMonster))) {
        stateCopy.add(newMonster);
      }
      if (newMonster.naturalStars == 4) {
        for (final monsterId in newMonster.monstersFoodIds) {
          final monster = MonstersDatas.getById(monsterId);
          if (monster != null) {
            stateCopy.add(monster);
          }
        }
      }
    }
    state = MonsterSorts.byId(list: stateCopy).result;
  }

  void addMonster(Monster monster) {
    final stateCopy = state;
    stateCopy.add(monster);
    state = MonsterSorts.byId(list: stateCopy).result;
  }

  void deleteMonster(Monster monster) {
    final stateCopy = state;
    final index = stateCopy.indexOf(monster);
    if (!index.isNegative) {
      stateCopy.removeAt(index);
    }
    state = MonsterSorts.byId(list: stateCopy).result;
  }
}
