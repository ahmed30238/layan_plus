// To parse this JSON data, do
//
//     final getAdventuresStoriesModel = getAdventuresStoriesModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_adventures_stories_model.g.dart';

List<GetAdventuresStoriesModel> getAdventuresStoriesModelFromJson(String str) => List<GetAdventuresStoriesModel>.from(json.decode(str).map((x) => GetAdventuresStoriesModel.fromJson(x)));

String getAdventuresStoriesModelToJson(List<GetAdventuresStoriesModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetAdventuresStoriesModel {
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
  String? type;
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
  String? publishStatus;
  @JsonKey(name: "creation_status")
  String? creationStatus;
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

  GetAdventuresStoriesModel({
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

  factory GetAdventuresStoriesModel.fromJson(Map<String, dynamic> json) => _$GetAdventuresStoriesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAdventuresStoriesModelToJson(this);
}

@JsonSerializable()
class Description {
  @JsonKey(name: "ar")
  String? ar;

  Description({
    this.ar,
  });

  factory Description.fromJson(Map<String, dynamic> json) => _$DescriptionFromJson(json);

  Map<String, dynamic> toJson() => _$DescriptionToJson(this);
}
