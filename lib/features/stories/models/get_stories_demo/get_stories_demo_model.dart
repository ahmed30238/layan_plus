import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_stories_demo_model.g.dart';

List<GetStoriesDemoModel> getStoriesDemoModelFromJson(String str) =>
    List<GetStoriesDemoModel>.from(
      json.decode(str).map((x) => GetStoriesDemoModel.fromJson(x)),
    );

String getStoriesDemoModelToJson(List<GetStoriesDemoModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetStoriesDemoModel {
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

  GetStoriesDemoModel({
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

  factory GetStoriesDemoModel.fromJson(Map<String, dynamic> json) =>
      _$GetStoriesDemoModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStoriesDemoModelToJson(this);
}
