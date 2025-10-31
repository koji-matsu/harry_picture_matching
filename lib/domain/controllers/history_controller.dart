import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/models/match_history.dart';
import '../../providers/providers.dart';

part 'history_controller.g.dart';

@riverpod
class HistoryController extends _$HistoryController {
  @override
  FutureOr<MatchHistory> build() async {
    final repository = ref.watch(historyRepositoryProvider);
    return await repository.getHistory();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repository = ref.read(historyRepositoryProvider);
      return await repository.getHistory();
    });
  }

  Future<void> clearHistory() async {
    final repository = ref.read(historyRepositoryProvider);
    await repository.clearHistory();
    await refresh();
  }
}
