import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/datas/monsters_datas.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster_sorts.dart';

part 'awakening_calc_providers.g.dart';

@riverpod
class MonsterSelectedList extends _$MonsterSelectedList {
  @override
  List<Monster> build() {
    return [];
  }

  void addMonster(Monster newMonster) {
    final stateCopy = state;
    stateCopy.add(newMonster);
    for (final monsterId in newMonster.monstersFoodIds) {
      final monster = MonstersDatas.getById(monsterId);
      if (monster != null) {
        stateCopy.add(monster);
      }
    }
    state = MonsterSorts.byId(list: stateCopy).result;
  }

  void deleteMonster(int id) {
    final stateCopy = state;
    final index = stateCopy.where((e) => e.id == id).firstOrNull?.id;
    if (index != null) {
      stateCopy.removeAt(index);
    }
    state = MonsterSorts.byId(list: stateCopy).result;
  }
}
