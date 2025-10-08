// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Story _$StoryFromJson(Map<String, dynamic> json) => Story(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  type: json['type'] as String,
  by: json['by'] as String,
  time: (json['time'] as num).toInt(),
  url: json['url'] as String?,
  text: json['text'] as String?,
  score: (json['score'] as num?)?.toInt(),
  kids: (json['kids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$StoryToJson(Story instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'by': instance.by,
  'time': instance.time,
  'url': instance.url,
  'text': instance.text,
  'score': instance.score,
  'kids': instance.kids,
};

Comment _$CommentFromJson(Map<String, dynamic> json) => Comment(
  id: (json['id'] as num).toInt(),
  by: json['by'] as String,
  time: (json['time'] as num).toInt(),
  text: json['text'] as String?,
  kids: (json['kids'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$CommentToJson(Comment instance) => <String, dynamic>{
  'id': instance.id,
  'by': instance.by,
  'time': instance.time,
  'text': instance.text,
  'kids': instance.kids,
};
