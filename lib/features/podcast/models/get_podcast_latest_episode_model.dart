import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../adventures_screen/adventures_models/get_adventures_stories_model.dart';
part 'get_podcast_latest_episode_model.g.dart';

List<GetPodcastLatestEpisodeModel> getPodcastLatestEpisodeModelFromJson(
  String str,
) => List<GetPodcastLatestEpisodeModel>.from(
  json.decode(str).map((x) => GetPodcastLatestEpisodeModel.fromJson(x)),
);

String getPodcastLatestEpisodeModelToJson(
  List<GetPodcastLatestEpisodeModel> data,
) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetPodcastLatestEpisodeModel {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "title")
  Description? title;
  @JsonKey(name: "description")
  Description? description;
  @JsonKey(name: "cover_image_url")
  String? coverImageUrl;
  @JsonKey(name: "duration_seconds")
  int? durationSeconds;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "podcast")
  Podcast? podcast;

  GetPodcastLatestEpisodeModel({
    this.id,
    this.title,
    this.description,
    this.coverImageUrl,
    this.durationSeconds,
    this.createdAt,
    this.podcast,
  });

  factory GetPodcastLatestEpisodeModel.fromJson(Map<String, dynamic> json) =>
      _$GetPodcastLatestEpisodeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPodcastLatestEpisodeModelToJson(this);
}

@JsonSerializable()
class Podcast {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "title")
  Description? title;
  @JsonKey(name: "subtitle")
  Description? subtitle;
  @JsonKey(name: "cover_image_url")
  String? coverImageUrl;
  @JsonKey(name: "square_cover_image_url")
  String? squareCoverImageUrl;
  @JsonKey(name: "vertical_cover_image_url")
  String? verticalCoverImageUrl;
  @JsonKey(name: "episode_count")
  int? episodeCount;
  @JsonKey(name: "publish_status")
  PublishStatus? publishStatus;

  Podcast({
    this.id,
    this.title,
    this.subtitle,
    this.coverImageUrl,
    this.squareCoverImageUrl,
    this.verticalCoverImageUrl,
    this.episodeCount,
    this.publishStatus,
  });

  factory Podcast.fromJson(Map<String, dynamic> json) =>
      _$PodcastFromJson(json);

  Map<String, dynamic> toJson() => _$PodcastToJson(this);
}

enum PublishStatus {
  @JsonValue("PUBLISHED")
  PUBLISHED,
}

final publishStatusValues = EnumValues({"PUBLISHED": PublishStatus.PUBLISHED});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
