import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/spell.dart';
import '../../providers/providers.dart';

part 'spell_controller.g.dart';

@riverpod
class SpellController extends _$SpellController {
  @override
  FutureOr<List<Spell>> build() async {
    final repository = ref.watch(characterRepositoryProvider);
    return await repository.getSpells();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(characterRepositoryProvider);
      return await repository.getSpells();
    });
  }
}
