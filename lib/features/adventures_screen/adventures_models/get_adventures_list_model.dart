import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
import 'get_adventures_stories_model.dart';

part 'get_adventures_list_model.g.dart';

GetAdventuresListModel getAdventuresListModelFromJson(String str) => GetAdventuresListModel.fromJson(json.decode(str));

String getAdventuresListModelToJson(GetAdventuresListModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetAdventuresListModel {
  @JsonKey(name: "count")
  int? count;
  @JsonKey(name: "next")
  dynamic next;
  @JsonKey(name: "previous")
  dynamic previous;
  @JsonKey(name: "results")
  List<Result>? results;

  GetAdventuresListModel({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  factory GetAdventuresListModel.fromJson(Map<String, dynamic> json) => _$GetAdventuresListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAdventuresListModelToJson(this);
}

@JsonSerializable()
class Result {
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

  Result({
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

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}

