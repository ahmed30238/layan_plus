import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_podcast_list_model.g.dart';

GetPodcastListModel getPodcastListModelFromJson(String str) => GetPodcastListModel.fromJson(json.decode(str));

String getPodcastListModelToJson(GetPodcastListModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetPodcastListModel {
  @JsonKey(name: "count")
  int? count;
  @JsonKey(name: "next")
  dynamic next;
  @JsonKey(name: "previous")
  dynamic previous;
  @JsonKey(name: "results")
  List<Result>? results;

  GetPodcastListModel({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  factory GetPodcastListModel.fromJson(Map<String, dynamic> json) => _$GetPodcastListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPodcastListModelToJson(this);
}

@JsonSerializable()
class Result {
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
  String? publishStatus;
  @JsonKey(name: "available_languages")
  List<int>? availableLanguages;
  @JsonKey(name: "episode_count")
  int? episodeCount;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  Result({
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
    this.episodeCount,
    this.createdAt,
  });

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
