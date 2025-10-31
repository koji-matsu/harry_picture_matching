import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/controllers/game_controller.dart';
import '../widgets/error_view.dart';

class GameScreen extends HookConsumerWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameState = ref.watch(gameControllerProvider);

    useEffect(() {
      Future.microtask(() {
        ref.read(gameControllerProvider.notifier).startNewGame();
      });
      return null;
    }, []);

    return Scaffold(
      appBar: AppBar(
        title: const Text('絵合わせゲーム'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(gameControllerProvider.notifier).startNewGame();
            },
          ),
        ],
      ),
      body: gameState.when(
        data: (state) {
          if (state.cards.isEmpty) {
            return const Center(child: Text('ゲームを開始してください'));
          }

          final allMatched = state.cards.every((card) => card.isMatched);

          return Column(
            children: [
              // スコア表示
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'マッチ数: ${state.matchCount} / 12',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.cyan.shade800,
                  ),
                ),
              ),

              // ゲームグリッド
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          crossAxisSpacing: 4,
                          mainAxisSpacing: 4,
                        ),
                    itemCount: 25,
                    itemBuilder: (context, index) {
                      return _GameCardWidget(
                        card: state.cards[index],
                        onTap: () {
                          ref
                              .read(gameControllerProvider.notifier)
                              .flipCard(index);
                        },
                      );
                    },
                  ),
                ),
              ),

              // クリア表示
              if (allMatched)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const Text(
                        '🎉 おめでとうございます！ 🎉',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: const Text('スタート画面に戻る'),
                      ),
                    ],
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => ErrorView(
          message: error.toString(),
          onRetry: () {
            ref.read(gameControllerProvider.notifier).startNewGame();
          },
        ),
      ),
    );
  }
}

class _GameCardWidget extends StatelessWidget {
  final dynamic card;
  final VoidCallback onTap;

  const _GameCardWidget({required this.card, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isRevealed = card.isFlipped || card.isMatched;

    return GestureDetector(
      onTap: isRevealed ? null : onTap,
      child: Card(
        elevation: isRevealed ? 2 : 6,
        color: card.isMatched
            ? Colors.green.shade100
            : isRevealed
            ? Colors.white
            : Colors.cyan.shade300,
        child: isRevealed
            ? Padding(
                padding: const EdgeInsets.all(2.0),
                child: card.imageUrl != null
                    ? Image.network(
                        card.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) {
                          return const Center(
                            child: Icon(Icons.person, size: 30),
                          );
                        },
                      )
                    : const Center(child: Icon(Icons.person, size: 30)),
              )
            : Center(
                child: Icon(
                  Icons.help_outline,
                  size: 30,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
      ),
    );
  }
}
