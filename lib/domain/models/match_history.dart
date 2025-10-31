import 'package:freezed_annotation/freezed_annotation.dart';

part 'match_history.freezed.dart';
part 'match_history.g.dart';

@freezed
abstract class MatchHistory with _$MatchHistory {
  const factory MatchHistory({@Default({}) Map<String, int> characterMatches}) = _MatchHistory;

  factory MatchHistory.fromJson(Map<String, dynamic> json) => _$MatchHistoryFromJson(json);
}
