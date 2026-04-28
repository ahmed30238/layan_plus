import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
import 'get_adventures_stories_model.dart';
part 'get_adventures_retrieve_model.g.dart';

GetAdventuresRetrieveModel getAdventuresRetrieveModelFromJson(String str) =>
    GetAdventuresRetrieveModel.fromJson(json.decode(str));

String getAdventuresRetrieveModelToJson(GetAdventuresRetrieveModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class GetAdventuresRetrieveModel {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  Description? title;
  @JsonKey(name: "subtitle")
  Description? subtitle;
  @JsonKey(name: "description")
  Description? description;
  @JsonKey(name: "image_url")
  String? imageUrl;
  @JsonKey(name: "story_count")
  int? storyCount;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "is_new")
  bool? isNew;
  @JsonKey(name: "is_trending")
  bool? isTrending;
  @JsonKey(name: "featured")
  bool? featured;
  @JsonKey(name: "progress")
  int? progress;
  @JsonKey(name: "completed")
  bool? completed;

  GetAdventuresRetrieveModel({
    this.id,
    this.title,
    this.subtitle,
    this.description,
    this.imageUrl,
    this.storyCount,
    this.createdAt,
    this.status,
    this.isNew,
    this.isTrending,
    this.featured,
    this.progress,
    this.completed,
  });

  factory GetAdventuresRetrieveModel.fromJson(Map<String, dynamic> json) =>
      _$GetAdventuresRetrieveModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAdventuresRetrieveModelToJson(this);
}
