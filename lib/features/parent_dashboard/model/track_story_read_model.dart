// To parse this JSON data, do
//
//     final trackStoryReadModel = trackStoryReadModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'track_story_read_model.g.dart';

TrackStoryReadModel trackStoryReadModelFromJson(String str) => TrackStoryReadModel.fromJson(json.decode(str));

String trackStoryReadModelToJson(TrackStoryReadModel data) => json.encode(data.toJson());

@JsonSerializable()
class TrackStoryReadModel {
  @JsonKey(name: "success")
  bool? success;
  @JsonKey(name: "stories_read_this_month")
  int? storiesReadThisMonth;

  TrackStoryReadModel({
    this.success,
    this.storiesReadThisMonth,
  });

  factory TrackStoryReadModel.fromJson(Map<String, dynamic> json) => _$TrackStoryReadModelFromJson(json);

  Map<String, dynamic> toJson() => _$TrackStoryReadModelToJson(this);
}
