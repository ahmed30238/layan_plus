import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'track_audio_play_model.g.dart';

TrackAudioPlayModel trackAudioPlayModelFromJson(String str) =>
    TrackAudioPlayModel.fromJson(json.decode(str));

String trackAudioPlayModelToJson(TrackAudioPlayModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class TrackAudioPlayModel {
  @JsonKey(name: "success")
  bool? success;
  @JsonKey(name: "audio_plays_today")
  int? audioPlaysToday;

  TrackAudioPlayModel({this.success, this.audioPlaysToday});

  factory TrackAudioPlayModel.fromJson(Map<String, dynamic> json) =>
      _$TrackAudioPlayModelFromJson(json);

  Map<String, dynamic> toJson() => _$TrackAudioPlayModelToJson(this);
}
