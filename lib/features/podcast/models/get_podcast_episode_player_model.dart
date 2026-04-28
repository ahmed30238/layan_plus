import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_podcast_episode_player_model.g.dart';

GetPodcastEpisodePlayerModel getPodcastEpisodePlayerModelFromJson(String str) =>
    GetPodcastEpisodePlayerModel.fromJson(json.decode(str));

String getPodcastEpisodePlayerModelToJson(GetPodcastEpisodePlayerModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class GetPodcastEpisodePlayerModel {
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

  GetPodcastEpisodePlayerModel({
    this.audioUrl,
    this.episodeId,
    this.podcastId,
    this.title,
    this.durationSeconds,
  });

  factory GetPodcastEpisodePlayerModel.fromJson(Map<String, dynamic> json) =>
      _$GetPodcastEpisodePlayerModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPodcastEpisodePlayerModelToJson(this);
}

@JsonSerializable()
class Title {
  @JsonKey(name: "ar")
  String? ar;

  Title({this.ar});

  factory Title.fromJson(Map<String, dynamic> json) => _$TitleFromJson(json);

  Map<String, dynamic> toJson() => _$TitleToJson(this);
}
