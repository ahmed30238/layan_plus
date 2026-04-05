// To parse this JSON data, do
//
//     final getChildrenListModel = getChildrenListModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_children_list_model.g.dart';

GetChildrenListModel getChildrenListModelFromJson(String str) => GetChildrenListModel.fromJson(json.decode(str));

String getChildrenListModelToJson(GetChildrenListModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetChildrenListModel {
  @JsonKey(name: "count")
  int? count;
  @JsonKey(name: "next")
  dynamic next;
  @JsonKey(name: "previous")
  dynamic previous;
  @JsonKey(name: "results")
  List<Result>? results;

  GetChildrenListModel({
    this.count,
    this.next,
    this.previous,
    this.results,
  });

  factory GetChildrenListModel.fromJson(Map<String, dynamic> json) => _$GetChildrenListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetChildrenListModelToJson(this);
}

@JsonSerializable()
class Result {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "birth_date")
  dynamic birthDate;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "level")
  int? level;
  @JsonKey(name: "points")
  int? points;
  @JsonKey(name: "total_points_earned")
  int? totalPointsEarned;
  @JsonKey(name: "age")
  int? age;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "animal_code")
  List<String>? animalCode;
  @JsonKey(name: "prize_points_goal")
  int? prizePointsGoal;
  @JsonKey(name: "prize")
  dynamic prize;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;
  @JsonKey(name: "is_default_child")
  bool? isDefaultChild;

  Result({
    this.id,
    this.name,
    this.avatar,
    this.birthDate,
    this.gender,
    this.level,
    this.points,
    this.totalPointsEarned,
    this.age,
    this.displayName,
    this.animalCode,
    this.prizePointsGoal,
    this.prize,
    this.createdAt,
    this.updatedAt,
    this.isDefaultChild,
  });

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
