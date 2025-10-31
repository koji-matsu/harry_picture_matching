import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../../domain/models/character.dart';
import '../../domain/models/spell.dart';
import '../api/harry_potter_api.dart';

class CharacterRepository {
  final HarryPotterApi _api;
  final Logger _logger = Logger();

  CharacterRepository(this._api);

  Future<List<Character>> getCharacters() async {
    try {
      final characters = await _api.getCharacters();
      // 画像があるキャラクターのみをフィルタリング
      return characters
          .where((c) => c.image != null && c.image!.isNotEmpty)
          .toList();
    } on DioException catch (e) {
      _logger.e('Failed to fetch characters', error: e);
      throw Exception('キャラクター情報の取得に失敗しました');
    } catch (e) {
      _logger.e('Unexpected error', error: e);
      throw Exception('予期しないエラーが発生しました');
    }
  }

  Future<List<Spell>> getSpells() async {
    try {
      return await _api.getSpells();
    } on DioException catch (e) {
      _logger.e('Failed to fetch spells', error: e);
      throw Exception('呪文情報の取得に失敗しました');
    } catch (e) {
      _logger.e('Unexpected error', error: e);
      throw Exception('予期しないエラーが発生しました');
    }
  }
}
