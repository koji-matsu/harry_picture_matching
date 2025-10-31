// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'match_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MatchHistory {

 Map<String, int> get characterMatches;
/// Create a copy of MatchHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchHistoryCopyWith<MatchHistory> get copyWith => _$MatchHistoryCopyWithImpl<MatchHistory>(this as MatchHistory, _$identity);

  /// Serializes this MatchHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchHistory&&const DeepCollectionEquality().equals(other.characterMatches, characterMatches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(characterMatches));

@override
String toString() {
  return 'MatchHistory(characterMatches: $characterMatches)';
}


}

/// @nodoc
abstract mixin class $MatchHistoryCopyWith<$Res>  {
  factory $MatchHistoryCopyWith(MatchHistory value, $Res Function(MatchHistory) _then) = _$MatchHistoryCopyWithImpl;
@useResult
$Res call({
 Map<String, int> characterMatches
});




}
/// @nodoc
class _$MatchHistoryCopyWithImpl<$Res>
    implements $MatchHistoryCopyWith<$Res> {
  _$MatchHistoryCopyWithImpl(this._self, this._then);

  final MatchHistory _self;
  final $Res Function(MatchHistory) _then;

/// Create a copy of MatchHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? characterMatches = null,}) {
  return _then(_self.copyWith(
characterMatches: null == characterMatches ? _self.characterMatches : characterMatches // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [MatchHistory].
extension MatchHistoryPatterns on MatchHistory {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchHistory() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchHistory value)  $default,){
final _that = this;
switch (_that) {
case _MatchHistory():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchHistory value)?  $default,){
final _that = this;
switch (_that) {
case _MatchHistory() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, int> characterMatches)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MatchHistory() when $default != null:
return $default(_that.characterMatches);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, int> characterMatches)  $default,) {final _that = this;
switch (_that) {
case _MatchHistory():
return $default(_that.characterMatches);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, int> characterMatches)?  $default,) {final _that = this;
switch (_that) {
case _MatchHistory() when $default != null:
return $default(_that.characterMatches);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MatchHistory implements MatchHistory {
  const _MatchHistory({final  Map<String, int> characterMatches = const {}}): _characterMatches = characterMatches;
  factory _MatchHistory.fromJson(Map<String, dynamic> json) => _$MatchHistoryFromJson(json);

 final  Map<String, int> _characterMatches;
@override@JsonKey() Map<String, int> get characterMatches {
  if (_characterMatches is EqualUnmodifiableMapView) return _characterMatches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_characterMatches);
}


/// Create a copy of MatchHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchHistoryCopyWith<_MatchHistory> get copyWith => __$MatchHistoryCopyWithImpl<_MatchHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchHistory&&const DeepCollectionEquality().equals(other._characterMatches, _characterMatches));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_characterMatches));

@override
String toString() {
  return 'MatchHistory(characterMatches: $characterMatches)';
}


}

/// @nodoc
abstract mixin class _$MatchHistoryCopyWith<$Res> implements $MatchHistoryCopyWith<$Res> {
  factory _$MatchHistoryCopyWith(_MatchHistory value, $Res Function(_MatchHistory) _then) = __$MatchHistoryCopyWithImpl;
@override @useResult
$Res call({
 Map<String, int> characterMatches
});




}
/// @nodoc
class __$MatchHistoryCopyWithImpl<$Res>
    implements _$MatchHistoryCopyWith<$Res> {
  __$MatchHistoryCopyWithImpl(this._self, this._then);

  final _MatchHistory _self;
  final $Res Function(_MatchHistory) _then;

/// Create a copy of MatchHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? characterMatches = null,}) {
  return _then(_MatchHistory(
characterMatches: null == characterMatches ? _self._characterMatches : characterMatches // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}

// dart format on
