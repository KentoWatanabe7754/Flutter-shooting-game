// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Score _$ScoreFromJson(Map<String, dynamic> json) => _Score(
  currentScore: (json['currentScore'] as num).toInt(),
  highScore: (json['highScore'] as num).toInt(),
);

Map<String, dynamic> _$ScoreToJson(_Score instance) => <String, dynamic>{
  'currentScore': instance.currentScore,
  'highScore': instance.highScore,
};
