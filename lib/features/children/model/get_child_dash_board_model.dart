// To parse this JSON data, do
//
//     final getChildDashBoardModel = getChildDashBoardModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_child_dash_board_model.g.dart';

GetChildDashBoardModel getChildDashBoardModelFromJson(String str) => GetChildDashBoardModel.fromJson(json.decode(str));

String getChildDashBoardModelToJson(GetChildDashBoardModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetChildDashBoardModel {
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

  GetChildDashBoardModel({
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

  factory GetChildDashBoardModel.fromJson(Map<String, dynamic> json) => _$GetChildDashBoardModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetChildDashBoardModelToJson(this);
}
