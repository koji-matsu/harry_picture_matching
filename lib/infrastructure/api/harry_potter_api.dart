import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../domain/models/character.dart';
import '../../domain/models/spell.dart';

part 'harry_potter_api.g.dart';

@RestApi(baseUrl: 'https://hp-api.onrender.com/api')
abstract class HarryPotterApi {
  factory HarryPotterApi(Dio dio, {String baseUrl}) = _HarryPotterApi;

  @GET('/characters')
  Future<List<Character>> getCharacters();

  @GET('/spells')
  Future<List<Spell>> getSpells();
}
