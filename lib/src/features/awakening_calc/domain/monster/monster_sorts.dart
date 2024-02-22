import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sw_fusion_awakening_calculator/src/features/awakening_calc/domain/monster/monster.dart';

part 'monster_sorts.freezed.dart';

@freezed
class MonsterSorts with _$MonsterSorts {
  MonsterSorts._();

  factory MonsterSorts.byId({List<Monster>? list}) = _ById;

    List<Monster> get result {
    return when(
        byId: (list) {
        List<Monster> uList = [];
        uList.addAll(list ?? []);
        uList.sort((a, b) => a.id.compareTo(b.id));
        return uList;
        },
    );
    }

  static List<Monster> appliSorts(
    List<Monster> list,
    List<MonsterSorts> sorts,
  ) {
    List<Monster> finalList = list;
    for (MonsterSorts sort in sorts) {
        finalList = sort.copyWith(list: finalList).result;
    }
    return finalList;
    }
}