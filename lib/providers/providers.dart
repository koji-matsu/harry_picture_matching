import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../infrastructure/api/harry_potter_api.dart';
import '../infrastructure/repositories/character_repository.dart';
import '../infrastructure/repositories/history_repository.dart';

part 'providers.g.dart';

@riverpod
Dio dio(Ref ref) {
  final dio = Dio();
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);
  return dio;
}

@riverpod
HarryPotterApi harryPotterApi(Ref ref) {
  final dio = ref.watch(dioProvider);
  return HarryPotterApi(dio);
}

@riverpod
CharacterRepository characterRepository(Ref ref) {
  final api = ref.watch(harryPotterApiProvider);
  return CharacterRepository(api);
}

@riverpod
HistoryRepository historyRepository(Ref ref) {
  return HistoryRepository();
}
