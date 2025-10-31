import 'package:freezed_annotation/freezed_annotation.dart';

part 'game_state.freezed.dart';

@freezed
abstract class GameState with _$GameState {
  const factory GameState({
    @Default([]) List<GameCard> cards,
    @Default([]) List<int> selectedIndices,
    @Default(0) int matchCount,
    @Default(false) bool isChecking,
  }) = _GameState;
}

@freezed
abstract class GameCard with _$GameCard {
  const factory GameCard({
    required String id,
    required String characterId,
    required String characterName,
    required String? imageUrl,
    @Default(false) bool isMatched,
    @Default(false) bool isFlipped,
  }) = _GameCard;
}
