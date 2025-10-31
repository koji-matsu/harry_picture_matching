// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameState {

 List<GameCard> get cards; List<int> get selectedIndices; int get matchCount; bool get isChecking;
/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameStateCopyWith<GameState> get copyWith => _$GameStateCopyWithImpl<GameState>(this as GameState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState&&const DeepCollectionEquality().equals(other.cards, cards)&&const DeepCollectionEquality().equals(other.selectedIndices, selectedIndices)&&(identical(other.matchCount, matchCount) || other.matchCount == matchCount)&&(identical(other.isChecking, isChecking) || other.isChecking == isChecking));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cards),const DeepCollectionEquality().hash(selectedIndices),matchCount,isChecking);

@override
String toString() {
  return 'GameState(cards: $cards, selectedIndices: $selectedIndices, matchCount: $matchCount, isChecking: $isChecking)';
}


}

/// @nodoc
abstract mixin class $GameStateCopyWith<$Res>  {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) _then) = _$GameStateCopyWithImpl;
@useResult
$Res call({
 List<GameCard> cards, List<int> selectedIndices, int matchCount, bool isChecking
});




}
/// @nodoc
class _$GameStateCopyWithImpl<$Res>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._self, this._then);

  final GameState _self;
  final $Res Function(GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cards = null,Object? selectedIndices = null,Object? matchCount = null,Object? isChecking = null,}) {
  return _then(_self.copyWith(
cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<GameCard>,selectedIndices: null == selectedIndices ? _self.selectedIndices : selectedIndices // ignore: cast_nullable_to_non_nullable
as List<int>,matchCount: null == matchCount ? _self.matchCount : matchCount // ignore: cast_nullable_to_non_nullable
as int,isChecking: null == isChecking ? _self.isChecking : isChecking // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameState value)  $default,){
final _that = this;
switch (_that) {
case _GameState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameState value)?  $default,){
final _that = this;
switch (_that) {
case _GameState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GameCard> cards,  List<int> selectedIndices,  int matchCount,  bool isChecking)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.cards,_that.selectedIndices,_that.matchCount,_that.isChecking);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GameCard> cards,  List<int> selectedIndices,  int matchCount,  bool isChecking)  $default,) {final _that = this;
switch (_that) {
case _GameState():
return $default(_that.cards,_that.selectedIndices,_that.matchCount,_that.isChecking);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GameCard> cards,  List<int> selectedIndices,  int matchCount,  bool isChecking)?  $default,) {final _that = this;
switch (_that) {
case _GameState() when $default != null:
return $default(_that.cards,_that.selectedIndices,_that.matchCount,_that.isChecking);case _:
  return null;

}
}

}

/// @nodoc


class _GameState implements GameState {
  const _GameState({final  List<GameCard> cards = const [], final  List<int> selectedIndices = const [], this.matchCount = 0, this.isChecking = false}): _cards = cards,_selectedIndices = selectedIndices;
  

 final  List<GameCard> _cards;
@override@JsonKey() List<GameCard> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

 final  List<int> _selectedIndices;
@override@JsonKey() List<int> get selectedIndices {
  if (_selectedIndices is EqualUnmodifiableListView) return _selectedIndices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedIndices);
}

@override@JsonKey() final  int matchCount;
@override@JsonKey() final  bool isChecking;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameStateCopyWith<_GameState> get copyWith => __$GameStateCopyWithImpl<_GameState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameState&&const DeepCollectionEquality().equals(other._cards, _cards)&&const DeepCollectionEquality().equals(other._selectedIndices, _selectedIndices)&&(identical(other.matchCount, matchCount) || other.matchCount == matchCount)&&(identical(other.isChecking, isChecking) || other.isChecking == isChecking));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cards),const DeepCollectionEquality().hash(_selectedIndices),matchCount,isChecking);

@override
String toString() {
  return 'GameState(cards: $cards, selectedIndices: $selectedIndices, matchCount: $matchCount, isChecking: $isChecking)';
}


}

/// @nodoc
abstract mixin class _$GameStateCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory _$GameStateCopyWith(_GameState value, $Res Function(_GameState) _then) = __$GameStateCopyWithImpl;
@override @useResult
$Res call({
 List<GameCard> cards, List<int> selectedIndices, int matchCount, bool isChecking
});




}
/// @nodoc
class __$GameStateCopyWithImpl<$Res>
    implements _$GameStateCopyWith<$Res> {
  __$GameStateCopyWithImpl(this._self, this._then);

  final _GameState _self;
  final $Res Function(_GameState) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cards = null,Object? selectedIndices = null,Object? matchCount = null,Object? isChecking = null,}) {
  return _then(_GameState(
cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<GameCard>,selectedIndices: null == selectedIndices ? _self._selectedIndices : selectedIndices // ignore: cast_nullable_to_non_nullable
as List<int>,matchCount: null == matchCount ? _self.matchCount : matchCount // ignore: cast_nullable_to_non_nullable
as int,isChecking: null == isChecking ? _self.isChecking : isChecking // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GameCard {

 String get id; String get characterId; String get characterName; String? get imageUrl; bool get isMatched; bool get isFlipped;
/// Create a copy of GameCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameCardCopyWith<GameCard> get copyWith => _$GameCardCopyWithImpl<GameCard>(this as GameCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameCard&&(identical(other.id, id) || other.id == id)&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.characterName, characterName) || other.characterName == characterName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isMatched, isMatched) || other.isMatched == isMatched)&&(identical(other.isFlipped, isFlipped) || other.isFlipped == isFlipped));
}


@override
int get hashCode => Object.hash(runtimeType,id,characterId,characterName,imageUrl,isMatched,isFlipped);

@override
String toString() {
  return 'GameCard(id: $id, characterId: $characterId, characterName: $characterName, imageUrl: $imageUrl, isMatched: $isMatched, isFlipped: $isFlipped)';
}


}

/// @nodoc
abstract mixin class $GameCardCopyWith<$Res>  {
  factory $GameCardCopyWith(GameCard value, $Res Function(GameCard) _then) = _$GameCardCopyWithImpl;
@useResult
$Res call({
 String id, String characterId, String characterName, String? imageUrl, bool isMatched, bool isFlipped
});




}
/// @nodoc
class _$GameCardCopyWithImpl<$Res>
    implements $GameCardCopyWith<$Res> {
  _$GameCardCopyWithImpl(this._self, this._then);

  final GameCard _self;
  final $Res Function(GameCard) _then;

/// Create a copy of GameCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? characterId = null,Object? characterName = null,Object? imageUrl = freezed,Object? isMatched = null,Object? isFlipped = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,characterName: null == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isMatched: null == isMatched ? _self.isMatched : isMatched // ignore: cast_nullable_to_non_nullable
as bool,isFlipped: null == isFlipped ? _self.isFlipped : isFlipped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GameCard].
extension GameCardPatterns on GameCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameCard value)  $default,){
final _that = this;
switch (_that) {
case _GameCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameCard value)?  $default,){
final _that = this;
switch (_that) {
case _GameCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String characterId,  String characterName,  String? imageUrl,  bool isMatched,  bool isFlipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameCard() when $default != null:
return $default(_that.id,_that.characterId,_that.characterName,_that.imageUrl,_that.isMatched,_that.isFlipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String characterId,  String characterName,  String? imageUrl,  bool isMatched,  bool isFlipped)  $default,) {final _that = this;
switch (_that) {
case _GameCard():
return $default(_that.id,_that.characterId,_that.characterName,_that.imageUrl,_that.isMatched,_that.isFlipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String characterId,  String characterName,  String? imageUrl,  bool isMatched,  bool isFlipped)?  $default,) {final _that = this;
switch (_that) {
case _GameCard() when $default != null:
return $default(_that.id,_that.characterId,_that.characterName,_that.imageUrl,_that.isMatched,_that.isFlipped);case _:
  return null;

}
}

}

/// @nodoc


class _GameCard implements GameCard {
  const _GameCard({required this.id, required this.characterId, required this.characterName, required this.imageUrl, this.isMatched = false, this.isFlipped = false});
  

@override final  String id;
@override final  String characterId;
@override final  String characterName;
@override final  String? imageUrl;
@override@JsonKey() final  bool isMatched;
@override@JsonKey() final  bool isFlipped;

/// Create a copy of GameCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameCardCopyWith<_GameCard> get copyWith => __$GameCardCopyWithImpl<_GameCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameCard&&(identical(other.id, id) || other.id == id)&&(identical(other.characterId, characterId) || other.characterId == characterId)&&(identical(other.characterName, characterName) || other.characterName == characterName)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isMatched, isMatched) || other.isMatched == isMatched)&&(identical(other.isFlipped, isFlipped) || other.isFlipped == isFlipped));
}


@override
int get hashCode => Object.hash(runtimeType,id,characterId,characterName,imageUrl,isMatched,isFlipped);

@override
String toString() {
  return 'GameCard(id: $id, characterId: $characterId, characterName: $characterName, imageUrl: $imageUrl, isMatched: $isMatched, isFlipped: $isFlipped)';
}


}

/// @nodoc
abstract mixin class _$GameCardCopyWith<$Res> implements $GameCardCopyWith<$Res> {
  factory _$GameCardCopyWith(_GameCard value, $Res Function(_GameCard) _then) = __$GameCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String characterId, String characterName, String? imageUrl, bool isMatched, bool isFlipped
});




}
/// @nodoc
class __$GameCardCopyWithImpl<$Res>
    implements _$GameCardCopyWith<$Res> {
  __$GameCardCopyWithImpl(this._self, this._then);

  final _GameCard _self;
  final $Res Function(_GameCard) _then;

/// Create a copy of GameCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? characterId = null,Object? characterName = null,Object? imageUrl = freezed,Object? isMatched = null,Object? isFlipped = null,}) {
  return _then(_GameCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,characterId: null == characterId ? _self.characterId : characterId // ignore: cast_nullable_to_non_nullable
as String,characterName: null == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isMatched: null == isMatched ? _self.isMatched : isMatched // ignore: cast_nullable_to_non_nullable
as bool,isFlipped: null == isFlipped ? _self.isFlipped : isFlipped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
