import 'package:freezed_annotation/freezed_annotation.dart';

part 'essences.freezed.dart';

@freezed
class EssencesPackage with _$EssencesPackage {
  factory EssencesPackage({
    @Default(0) int litMagic,
    @Default(0) int medMagic,
    @Default(0) int bigMagic,
    @Default(0) int litFire,
    @Default(0) int medFire,
    @Default(0) int bigFire,
    @Default(0) int litWater,
    @Default(0) int medWater,
    @Default(0) int bigWater,
    @Default(0) int litWind,
    @Default(0) int medWind,
    @Default(0) int bigWind,
    @Default(0) int litDark,
    @Default(0) int medDark,
    @Default(0) int bigDark,
    @Default(0) int litLight,
    @Default(0) int medLight,
    @Default(0) int bigLight,
  }) = _LotOfEssences;
}
