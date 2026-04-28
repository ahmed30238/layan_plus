import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
part 'get_podcast_resume_model.g.dart';

GetPodcastResumeModel getPodcastResumeModelFromJson(String str) =>
    GetPodcastResumeModel.fromJson(json.decode(str));

String getPodcastResumeModelToJson(GetPodcastResumeModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class GetPodcastResumeModel {
  @JsonKey(name: "audio_url")
  String? audioUrl;
  @JsonKey(name: "episode_id")
  String? episodeId;
  @JsonKey(name: "podcast_id")
  String? podcastId;
  @JsonKey(name: "title")
  Title? title;
  @JsonKey(name: "duration_seconds")
  int? durationSeconds;

  GetPodcastResumeModel({
    this.audioUrl,
    this.episodeId,
    this.podcastId,
    this.title,
    this.durationSeconds,
  });

  factory GetPodcastResumeModel.fromJson(Map<String, dynamic> json) =>
      _$GetPodcastResumeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPodcastResumeModelToJson(this);
}

@JsonSerializable()
class Title {
  @JsonKey(name: "ar")
  String? ar;

  Title({this.ar});

  factory Title.fromJson(Map<String, dynamic> json) => _$TitleFromJson(json);

  Map<String, dynamic> toJson() => _$TitleToJson(this);
}
