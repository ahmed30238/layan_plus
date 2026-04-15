// To parse this JSON data, do
//
//     final childDashBoardModel = childDashBoardModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'child_dash_board_model.g.dart';

ChildDashBoardModel childDashBoardModelFromJson(String str) => ChildDashBoardModel.fromJson(json.decode(str));

String childDashBoardModelToJson(ChildDashBoardModel data) => json.encode(data.toJson());

@JsonSerializable()
class ChildDashBoardModel {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "child_name")
  String? childName;
  @JsonKey(name: "level")
  int? level;
  @JsonKey(name: "points")
  int? points;
  @JsonKey(name: "total_points_earned")
  int? totalPointsEarned;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "has_prize")
  bool? hasPrize;
  @JsonKey(name: "prize")
  dynamic prize;
  @JsonKey(name: "streak_days")
  int? streakDays;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "goal_message")
  String? goalMessage;

  ChildDashBoardModel({
    this.id,
    this.name,
    this.displayName,
    this.childName,
    this.level,
    this.points,
    this.totalPointsEarned,
    this.avatar,
    this.hasPrize,
    this.prize,
    this.streakDays,
    this.message,
    this.goalMessage,
  });

  factory ChildDashBoardModel.fromJson(Map<String, dynamic> json) => _$ChildDashBoardModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChildDashBoardModelToJson(this);
}
