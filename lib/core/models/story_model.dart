import 'package:json_annotation/json_annotation.dart';

part 'story_model.g.dart';

@JsonSerializable()
class Story {
  final int id;
  final String title;
  final String type;
  final String by;
  final int time;
  final String? url;
  final String? text;
  final int? score;
  final List<int>? kids;

  Story({
    required this.id,
    required this.title,
    required this.type,
    required this.by,
    required this.time,
    this.url,
    this.text,
    this.score,
    this.kids,
  });

  factory Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);
  Map<String, dynamic> toJson() => _$StoryToJson(this);
}

@JsonSerializable()
class Comment {
  final int id;
  final String by;
  final int time;
  final String? text;
  final List<int>? kids;

  Comment({
    required this.id,
    required this.by,
    required this.time,
    this.text,
    this.kids,
  });

  factory Comment.fromJson(Map<String, dynamic> json) =>
      _$CommentFromJson(json);
  Map<String, dynamic> toJson() => _$CommentToJson(this);
}
