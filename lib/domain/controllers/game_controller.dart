import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/character.dart';
import '../../domain/models/game_state.dart';
import '../../providers/providers.dart';

part 'game_controller.g.dart';

@riverpod
class GameController extends _$GameController {
  @override
  FutureOr<GameState> build() async {
    return const GameState();
  }

  Future<void> startNewGame() async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(characterRepositoryProvider);
      final allCharacters = await repository.getCharacters();

      if (allCharacters.length < 13) {
        throw Exception('キャラクター数が不足しています');
      }

      // ランダムに13キャラクターを選択（25マス ÷ 2 = 12.5 → 13キャラ必要、1つは単独）
      final random = Random();
      final selectedCharacters = [...allCharacters]..shuffle(random);
      final gameCharacters = selectedCharacters.take(13).toList();

      // カードを作成（12キャラはペア、1キャラは単独）
      final cards = <GameCard>[];

      // 最初の12キャラクターはペアで追加
      for (int i = 0; i < 12; i++) {
        final char = gameCharacters[i];
        for (int j = 0; j < 2; j++) {
          cards.add(
            GameCard(
              id: '${char.id}_$j',
              characterId: char.id,
              characterName: char.name,
              imageUrl: char.image,
            ),
          );
        }
      }

      // 13番目のキャラクターは単独で追加
      final lastChar = gameCharacters[12];
      cards.add(
        GameCard(
          id: '${lastChar.id}_single',
          characterId: lastChar.id,
          characterName: lastChar.name,
          imageUrl: lastChar.image,
        ),
      );

      // シャッフル
      cards.shuffle(random);

      return GameState(cards: cards);
    });
  }

  void flipCard(int index) {
    final currentState = state.value;
    if (currentState == null || currentState.isChecking) return;

    final card = currentState.cards[index];
    if (card.isMatched || card.isFlipped) return;

    if (currentState.selectedIndices.length >= 2) return;

    // カードをフリップ
    final updatedCards = [...currentState.cards];
    updatedCards[index] = card.copyWith(isFlipped: true);

    final newSelectedIndices = [...currentState.selectedIndices, index];

    state = AsyncValue.data(
      currentState.copyWith(
        cards: updatedCards,
        selectedIndices: newSelectedIndices,
      ),
    );

    // 2枚選択されたらチェック
    if (newSelectedIndices.length == 2) {
      _checkMatch();
    }
  }

  Future<void> _checkMatch() async {
    final currentState = state.value;
    if (currentState == null) return;

    state = AsyncValue.data(currentState.copyWith(isChecking: true));

    await Future.delayed(const Duration(milliseconds: 600));

    final index1 = currentState.selectedIndices[0];
    final index2 = currentState.selectedIndices[1];
    final card1 = currentState.cards[index1];
    final card2 = currentState.cards[index2];

    final updatedCards = [...currentState.cards];

    if (card1.characterId == card2.characterId) {
      // マッチ
      updatedCards[index1] = card1.copyWith(isMatched: true);
      updatedCards[index2] = card2.copyWith(isMatched: true);

      // 履歴に記録
      final historyRepo = ref.read(historyRepositoryProvider);
      await historyRepo.incrementMatch(card1.characterName);

      state = AsyncValue.data(
        currentState.copyWith(
          cards: updatedCards,
          selectedIndices: [],
          matchCount: currentState.matchCount + 1,
          isChecking: false,
        ),
      );
    } else {
      // マッチしない - カードを裏返す
      updatedCards[index1] = card1.copyWith(isFlipped: false);
      updatedCards[index2] = card2.copyWith(isFlipped: false);

      state = AsyncValue.data(
        currentState.copyWith(
          cards: updatedCards,
          selectedIndices: [],
          isChecking: false,
        ),
      );
    }
  }
}
