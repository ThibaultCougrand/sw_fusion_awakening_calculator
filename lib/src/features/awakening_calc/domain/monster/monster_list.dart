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
      stateCopy.add(newMonster);
      for (final monsterId in newMonster.monstersFoodIds) {
        final monster = MonstersDatas.getById(monsterId);
        if (monster != null) {
          stateCopy.add(monster);
        }
      }
    }
    state = MonsterSorts.byId(list: stateCopy).result;
  }
}
