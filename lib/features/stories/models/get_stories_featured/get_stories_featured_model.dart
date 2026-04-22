// To parse this JSON data, do
//
//     final getStoriesFeaturedModel = getStoriesFeaturedModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_stories_featured_model.g.dart';

List<GetStoriesFeaturedModel> getStoriesFeaturedModelFromJson(String str) =>
    List<GetStoriesFeaturedModel>.from(
      json.decode(str).map((x) => GetStoriesFeaturedModel.fromJson(x)),
    );

String getStoriesFeaturedModelToJson(List<GetStoriesFeaturedModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetStoriesFeaturedModel {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "title")
  Description? title;
  @JsonKey(name: "subtitle")
  Description? subtitle;
  @JsonKey(name: "description")
  Description? description;
  @JsonKey(name: "image_url")
  String? imageUrl;
  @JsonKey(name: "hero_cover_image_url")
  String? heroCoverImageUrl;
  @JsonKey(name: "hero_cover_portrait_url")
  String? heroCoverPortraitUrl;
  @JsonKey(name: "hero_cover_tablet_url")
  String? heroCoverTabletUrl;
  @JsonKey(name: "hero_cover_square_url")
  String? heroCoverSquareUrl;
  @JsonKey(name: "detail_cover_image_url")
  String? detailCoverImageUrl;
  @JsonKey(name: "type")
  Type? type;
  @JsonKey(name: "category")
  dynamic category;
  @JsonKey(name: "linked_adventure_id")
  int? linkedAdventureId;
  @JsonKey(name: "is_free")
  bool? isFree;
  @JsonKey(name: "is_new")
  bool? isNew;
  @JsonKey(name: "is_demo")
  bool? isDemo;
  @JsonKey(name: "publish_status")
  PublishStatus? publishStatus;
  @JsonKey(name: "creation_status")
  CreationStatus? creationStatus;
  @JsonKey(name: "is_completed")
  bool? isCompleted;
  @JsonKey(name: "publish_at")
  DateTime? publishAt;
  @JsonKey(name: "points")
  int? points;
  @JsonKey(name: "page_count")
  int? pageCount;
  @JsonKey(name: "total_pages")
  int? totalPages;
  @JsonKey(name: "learning_goals")
  List<dynamic>? learningGoals;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  GetStoriesFeaturedModel({
    this.id,
    this.title,
    this.subtitle,
    this.description,
    this.imageUrl,
    this.heroCoverImageUrl,
    this.heroCoverPortraitUrl,
    this.heroCoverTabletUrl,
    this.heroCoverSquareUrl,
    this.detailCoverImageUrl,
    this.type,
    this.category,
    this.linkedAdventureId,
    this.isFree,
    this.isNew,
    this.isDemo,
    this.publishStatus,
    this.creationStatus,
    this.isCompleted,
    this.publishAt,
    this.points,
    this.pageCount,
    this.totalPages,
    this.learningGoals,
    this.createdAt,
  });

  factory GetStoriesFeaturedModel.fromJson(Map<String, dynamic> json) =>
      _$GetStoriesFeaturedModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStoriesFeaturedModelToJson(this);
}

enum CreationStatus {
  @JsonValue("reviewed")
  REVIEWED,
  @JsonValue("uploaded")
  UPLOADED,
}

final creationStatusValues = EnumValues({
  "reviewed": CreationStatus.REVIEWED,
  "uploaded": CreationStatus.UPLOADED,
});

enum PublishStatus {
  @JsonValue("COMING_SOON")
  COMING_SOON,
  @JsonValue("PUBLISHED")
  PUBLISHED,
}

final publishStatusValues = EnumValues({
  "COMING_SOON": PublishStatus.COMING_SOON,
  "PUBLISHED": PublishStatus.PUBLISHED,
});

enum Type {
  @JsonValue("audio")
  AUDIO,
  @JsonValue("comics")
  COMICS,
}

final typeValues = EnumValues({"audio": Type.AUDIO, "comics": Type.COMICS});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
