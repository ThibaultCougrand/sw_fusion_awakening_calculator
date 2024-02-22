import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/datas/monsters_datas.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/essences.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster_list.dart';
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

  void deleteMonster(Monster monster) {
    final stateCopy = state;
    final index = stateCopy.indexOf(monster);
    if (!index.isNegative) {
      stateCopy.removeAt(index);
    }
    state = MonsterSorts.byId(list: stateCopy).result;
  }
}

@riverpod
EssencesPackage totalEssences(TotalEssencesRef ref) {
  final monsters = ref.watch(monsterListProvider);
  int litMagic = 0;
  int medMagic = 0;
  int bigMagic = 0;
  int litFire = 0;
  int medFire = 0;
  int bigFire = 0;
  int litWater = 0;
  int medWater = 0;
  int bigWater = 0;
  int litWind = 0;
  int medWind = 0;
  int bigWind = 0;
  int litLight = 0;
  int medLight = 0;
  int bigLight = 0;
  int litDark = 0;
  int medDark = 0;
  int bigDark = 0;

  for (final monster in monsters) {
    litMagic += monster.essences.litMagic;
    medMagic += monster.essences.medMagic;
    bigMagic += monster.essences.bigMagic;
    litFire += monster.essences.litFire;
    medFire += monster.essences.medFire;
    bigFire += monster.essences.bigFire;
    litWater += monster.essences.litWater;
    medWater += monster.essences.medWater;
    bigWater += monster.essences.bigWater;
    litWind += monster.essences.litWind;
    medWind += monster.essences.medWind;
    bigWind += monster.essences.bigWind;
    litLight += monster.essences.litLight;
    medLight += monster.essences.medLight;
    bigLight += monster.essences.bigLight;
    litDark += monster.essences.litDark;
    medDark += monster.essences.medDark;
    bigDark += monster.essences.bigDark;
  }

  return EssencesPackage(
    litMagic: litMagic,
    medMagic: medMagic,
    bigMagic: bigMagic,
    litFire: litFire,
    medFire: medFire,
    bigFire: bigFire,
    litWater: litWater,
    medWater: medWater,
    bigWater: bigWater,
    litWind: litWind,
    medWind: medWind,
    bigWind: bigWind,
    litLight: litLight,
    medLight: medLight,
    bigLight: bigLight,
    litDark: litDark,
    medDark: medDark,
    bigDark: bigDark,
  );
}
