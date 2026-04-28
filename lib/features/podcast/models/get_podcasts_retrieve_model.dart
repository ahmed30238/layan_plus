import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
import '../../adventures_screen/adventures_models/get_adventures_stories_model.dart';
part 'get_podcasts_retrieve_model.g.dart';

GetPodcastRetrieveModel getPodcastRetrieveModelFromJson(String str) =>
    GetPodcastRetrieveModel.fromJson(json.decode(str));

String getPodcastRetrieveModelToJson(GetPodcastRetrieveModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class GetPodcastRetrieveModel {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "title")
  Description? title;
  @JsonKey(name: "subtitle")
  Description? subtitle;
  @JsonKey(name: "description")
  Description? description;
  @JsonKey(name: "cover_image_url")
  String? coverImageUrl;
  @JsonKey(name: "square_cover_image_url")
  String? squareCoverImageUrl;
  @JsonKey(name: "vertical_cover_image_url")
  String? verticalCoverImageUrl;
  @JsonKey(name: "hero_accent_color")
  String? heroAccentColor;
  @JsonKey(name: "is_demo")
  bool? isDemo;
  @JsonKey(name: "is_free")
  bool? isFree;
  @JsonKey(name: "is_new")
  bool? isNew;
  @JsonKey(name: "is_trending")
  bool? isTrending;
  @JsonKey(name: "publish_status")
  PublishStatus? publishStatus;
  @JsonKey(name: "available_languages")
  List<int>? availableLanguages;
  @JsonKey(name: "episodes")
  List<Episode>? episodes;
  @JsonKey(name: "episode_count")
  int? episodeCount;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  GetPodcastRetrieveModel({
    this.id,
    this.title,
    this.subtitle,
    this.description,
    this.coverImageUrl,
    this.squareCoverImageUrl,
    this.verticalCoverImageUrl,
    this.heroAccentColor,
    this.isDemo,
    this.isFree,
    this.isNew,
    this.isTrending,
    this.publishStatus,
    this.availableLanguages,
    this.episodes,
    this.episodeCount,
    this.createdAt,
  });

  factory GetPodcastRetrieveModel.fromJson(Map<String, dynamic> json) =>
      _$GetPodcastRetrieveModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPodcastRetrieveModelToJson(this);
}

@JsonSerializable()
class Episode {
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
  @JsonKey(name: "order")
  int? order;
  @JsonKey(name: "publish_status")
  PublishStatus? publishStatus;
  @JsonKey(name: "publish_at")
  dynamic publishAt;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  Episode({
    this.id,
    this.title,
    this.description,
    this.coverImageUrl,
    this.durationSeconds,
    this.order,
    this.publishStatus,
    this.publishAt,
    this.createdAt,
  });

  factory Episode.fromJson(Map<String, dynamic> json) =>
      _$EpisodeFromJson(json);

  Map<String, dynamic> toJson() => _$EpisodeToJson(this);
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
