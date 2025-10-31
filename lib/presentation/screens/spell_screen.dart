import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/controllers/spell_controller.dart';
import '../widgets/error_view.dart';

class SpellScreen extends ConsumerWidget {
  const SpellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spellState = ref.watch(spellControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('呪文一覧'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(spellControllerProvider.notifier).refresh();
            },
          ),
        ],
      ),
      body: spellState.when(
        data: (spells) {
          if (spells.isEmpty) {
            return const Center(child: Text('呪文が見つかりませんでした'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: spells.length,
            itemBuilder: (context, index) {
              final spell = spells[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.cyan.shade400,
                    child: const Icon(Icons.auto_awesome, color: Colors.white),
                  ),
                  title: Text(
                    spell.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  children: [
                    if (spell.description != null &&
                        spell.description!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          spell.description!,
                          style: const TextStyle(fontSize: 14),
                        ),
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text(
                          '説明がありません',
                          style: TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => ErrorView(
          message: error.toString(),
          onRetry: () {
            ref.read(spellControllerProvider.notifier).refresh();
          },
        ),
      ),
    );
  }
}
