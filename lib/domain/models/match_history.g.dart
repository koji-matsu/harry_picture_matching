// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MatchHistory _$MatchHistoryFromJson(Map<String, dynamic> json) =>
    _MatchHistory(
      characterMatches:
          (json['characterMatches'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const {},
    );

Map<String, dynamic> _$MatchHistoryToJson(_MatchHistory instance) =>
    <String, dynamic>{'characterMatches': instance.characterMatches};
