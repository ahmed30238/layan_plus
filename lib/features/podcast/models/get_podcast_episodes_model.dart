import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_podcast_episodes_model.g.dart';

List<GetPodcastEpisodesModel> getPodcastEpisodesModelFromJson(String str) =>
    List<GetPodcastEpisodesModel>.from(
      json.decode(str).map((x) => GetPodcastEpisodesModel.fromJson(x)),
    );

String getPodcastEpisodesModelToJson(List<GetPodcastEpisodesModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetPodcastEpisodesModel {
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

  GetPodcastEpisodesModel({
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

  factory GetPodcastEpisodesModel.fromJson(Map<String, dynamic> json) =>
      _$GetPodcastEpisodesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPodcastEpisodesModelToJson(this);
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
