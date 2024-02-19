import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/essences.dart';

part 'monster.freezed.dart';

@freezed
class Monster with _$Monster {
  factory Monster({
    required int id,
    required int naturalStars,
    required String name,
    required String family,
    required MonsterElement element,
    required EssencesPackage essences,
    @Default([]) List<int> monstersFoodIds,
  }) = _Monster;
}

enum MonsterElement {
  wind,
  fire,
  water,
  dark,
  light,
}
