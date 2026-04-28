import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'post_podcast_progress_model.g.dart';

PostPodcastProgressModel postPodcastProgressModelFromJson(String str) =>
    PostPodcastProgressModel.fromJson(json.decode(str));

String postPodcastProgressModelToJson(PostPodcastProgressModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class PostPodcastProgressModel {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "episode_id")
  String? episodeId;
  @JsonKey(name: "episode_title")
  String? episodeTitle;
  @JsonKey(name: "current_time")
  int? currentTime;
  @JsonKey(name: "completed")
  bool? completed;
  @JsonKey(name: "started_at")
  DateTime? startedAt;
  @JsonKey(name: "last_updated")
  DateTime? lastUpdated;
  @JsonKey(name: "completed_at")
  DateTime? completedAt;

  PostPodcastProgressModel({
    this.id,
    this.episodeId,
    this.episodeTitle,
    this.currentTime,
    this.completed,
    this.startedAt,
    this.lastUpdated,
    this.completedAt,
  });

  factory PostPodcastProgressModel.fromJson(Map<String, dynamic> json) =>
      _$PostPodcastProgressModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostPodcastProgressModelToJson(this);
}
