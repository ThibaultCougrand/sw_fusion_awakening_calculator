// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monster.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Monster {
  int get id => throw _privateConstructorUsedError;
  int get naturalStars => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get family => throw _privateConstructorUsedError;
  MonsterElement get element => throw _privateConstructorUsedError;
  EssencesPackage get essences => throw _privateConstructorUsedError;
  List<int> get monstersFoodIds => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MonsterCopyWith<Monster> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonsterCopyWith<$Res> {
  factory $MonsterCopyWith(Monster value, $Res Function(Monster) then) =
      _$MonsterCopyWithImpl<$Res, Monster>;
  @useResult
  $Res call(
      {int id,
      int naturalStars,
      String name,
      String family,
      MonsterElement element,
      EssencesPackage essences,
      List<int> monstersFoodIds});

  $EssencesPackageCopyWith<$Res> get essences;
}

/// @nodoc
class _$MonsterCopyWithImpl<$Res, $Val extends Monster>
    implements $MonsterCopyWith<$Res> {
  _$MonsterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? naturalStars = null,
    Object? name = null,
    Object? family = null,
    Object? element = null,
    Object? essences = null,
    Object? monstersFoodIds = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      naturalStars: null == naturalStars
          ? _value.naturalStars
          : naturalStars // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      family: null == family
          ? _value.family
          : family // ignore: cast_nullable_to_non_nullable
              as String,
      element: null == element
          ? _value.element
          : element // ignore: cast_nullable_to_non_nullable
              as MonsterElement,
      essences: null == essences
          ? _value.essences
          : essences // ignore: cast_nullable_to_non_nullable
              as EssencesPackage,
      monstersFoodIds: null == monstersFoodIds
          ? _value.monstersFoodIds
          : monstersFoodIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EssencesPackageCopyWith<$Res> get essences {
    return $EssencesPackageCopyWith<$Res>(_value.essences, (value) {
      return _then(_value.copyWith(essences: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MonsterImplCopyWith<$Res> implements $MonsterCopyWith<$Res> {
  factory _$$MonsterImplCopyWith(
          _$MonsterImpl value, $Res Function(_$MonsterImpl) then) =
      __$$MonsterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int naturalStars,
      String name,
      String family,
      MonsterElement element,
      EssencesPackage essences,
      List<int> monstersFoodIds});

  @override
  $EssencesPackageCopyWith<$Res> get essences;
}

/// @nodoc
class __$$MonsterImplCopyWithImpl<$Res>
    extends _$MonsterCopyWithImpl<$Res, _$MonsterImpl>
    implements _$$MonsterImplCopyWith<$Res> {
  __$$MonsterImplCopyWithImpl(
      _$MonsterImpl _value, $Res Function(_$MonsterImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? naturalStars = null,
    Object? name = null,
    Object? family = null,
    Object? element = null,
    Object? essences = null,
    Object? monstersFoodIds = null,
  }) {
    return _then(_$MonsterImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      naturalStars: null == naturalStars
          ? _value.naturalStars
          : naturalStars // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      family: null == family
          ? _value.family
          : family // ignore: cast_nullable_to_non_nullable
              as String,
      element: null == element
          ? _value.element
          : element // ignore: cast_nullable_to_non_nullable
              as MonsterElement,
      essences: null == essences
          ? _value.essences
          : essences // ignore: cast_nullable_to_non_nullable
              as EssencesPackage,
      monstersFoodIds: null == monstersFoodIds
          ? _value._monstersFoodIds
          : monstersFoodIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc

class _$MonsterImpl extends _Monster {
  _$MonsterImpl(
      {required this.id,
      required this.naturalStars,
      required this.name,
      required this.family,
      required this.element,
      required this.essences,
      final List<int> monstersFoodIds = const []})
      : _monstersFoodIds = monstersFoodIds,
        super._();

  @override
  final int id;
  @override
  final int naturalStars;
  @override
  final String name;
  @override
  final String family;
  @override
  final MonsterElement element;
  @override
  final EssencesPackage essences;
  final List<int> _monstersFoodIds;
  @override
  @JsonKey()
  List<int> get monstersFoodIds {
    if (_monstersFoodIds is EqualUnmodifiableListView) return _monstersFoodIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_monstersFoodIds);
  }

  @override
  String toString() {
    return 'Monster(id: $id, naturalStars: $naturalStars, name: $name, family: $family, element: $element, essences: $essences, monstersFoodIds: $monstersFoodIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonsterImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.naturalStars, naturalStars) ||
                other.naturalStars == naturalStars) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.element, element) || other.element == element) &&
            (identical(other.essences, essences) ||
                other.essences == essences) &&
            const DeepCollectionEquality()
                .equals(other._monstersFoodIds, _monstersFoodIds));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, naturalStars, name, family,
      element, essences, const DeepCollectionEquality().hash(_monstersFoodIds));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MonsterImplCopyWith<_$MonsterImpl> get copyWith =>
      __$$MonsterImplCopyWithImpl<_$MonsterImpl>(this, _$identity);
}

abstract class _Monster extends Monster {
  factory _Monster(
      {required final int id,
      required final int naturalStars,
      required final String name,
      required final String family,
      required final MonsterElement element,
      required final EssencesPackage essences,
      final List<int> monstersFoodIds}) = _$MonsterImpl;
  _Monster._() : super._();

  @override
  int get id;
  @override
  int get naturalStars;
  @override
  String get name;
  @override
  String get family;
  @override
  MonsterElement get element;
  @override
  EssencesPackage get essences;
  @override
  List<int> get monstersFoodIds;
  @override
  @JsonKey(ignore: true)
  _$$MonsterImplCopyWith<_$MonsterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
