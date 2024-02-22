// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monster_sorts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MonsterSorts {
  List<Monster>? get list => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Monster>? list) byId,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Monster>? list)? byId,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Monster>? list)? byId,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ById value) byId,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ById value)? byId,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ById value)? byId,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MonsterSortsCopyWith<MonsterSorts> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonsterSortsCopyWith<$Res> {
  factory $MonsterSortsCopyWith(
          MonsterSorts value, $Res Function(MonsterSorts) then) =
      _$MonsterSortsCopyWithImpl<$Res, MonsterSorts>;
  @useResult
  $Res call({List<Monster>? list});
}

/// @nodoc
class _$MonsterSortsCopyWithImpl<$Res, $Val extends MonsterSorts>
    implements $MonsterSortsCopyWith<$Res> {
  _$MonsterSortsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_value.copyWith(
      list: freezed == list
          ? _value.list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Monster>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ByIdImplCopyWith<$Res>
    implements $MonsterSortsCopyWith<$Res> {
  factory _$$ByIdImplCopyWith(
          _$ByIdImpl value, $Res Function(_$ByIdImpl) then) =
      __$$ByIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Monster>? list});
}

/// @nodoc
class __$$ByIdImplCopyWithImpl<$Res>
    extends _$MonsterSortsCopyWithImpl<$Res, _$ByIdImpl>
    implements _$$ByIdImplCopyWith<$Res> {
  __$$ByIdImplCopyWithImpl(_$ByIdImpl _value, $Res Function(_$ByIdImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? list = freezed,
  }) {
    return _then(_$ByIdImpl(
      list: freezed == list
          ? _value._list
          : list // ignore: cast_nullable_to_non_nullable
              as List<Monster>?,
    ));
  }
}

/// @nodoc

class _$ByIdImpl extends _ById {
  _$ByIdImpl({final List<Monster>? list})
      : _list = list,
        super._();

  final List<Monster>? _list;
  @override
  List<Monster>? get list {
    final value = _list;
    if (value == null) return null;
    if (_list is EqualUnmodifiableListView) return _list;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MonsterSorts.byId(list: $list)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ByIdImpl &&
            const DeepCollectionEquality().equals(other._list, _list));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_list));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ByIdImplCopyWith<_$ByIdImpl> get copyWith =>
      __$$ByIdImplCopyWithImpl<_$ByIdImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<Monster>? list) byId,
  }) {
    return byId(list);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<Monster>? list)? byId,
  }) {
    return byId?.call(list);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<Monster>? list)? byId,
    required TResult orElse(),
  }) {
    if (byId != null) {
      return byId(list);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_ById value) byId,
  }) {
    return byId(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_ById value)? byId,
  }) {
    return byId?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_ById value)? byId,
    required TResult orElse(),
  }) {
    if (byId != null) {
      return byId(this);
    }
    return orElse();
  }
}

abstract class _ById extends MonsterSorts {
  factory _ById({final List<Monster>? list}) = _$ByIdImpl;
  _ById._() : super._();

  @override
  List<Monster>? get list;
  @override
  @JsonKey(ignore: true)
  _$$ByIdImplCopyWith<_$ByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
