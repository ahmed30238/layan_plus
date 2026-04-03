import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import '../../../adventures_screen/adventures_models/get_adventures_stories_model.dart';

part 'get_stories_demo_by_id_model.g.dart';

GetStoriesDemoByIdModel getStoriesDemoByIdModelFromJson(String str) => GetStoriesDemoByIdModel.fromJson(json.decode(str));

String getStoriesDemoByIdModelToJson(GetStoriesDemoByIdModel data) => json.encode(data.toJson());

@JsonSerializable()
class GetStoriesDemoByIdModel {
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
  @JsonKey(name: "pages")
  List<Page>? pages;
  @JsonKey(name: "accent_audio_files")
  AccentAudioFiles? accentAudioFiles;
  @JsonKey(name: "learning_goals")
  List<dynamic>? learningGoals;
  @JsonKey(name: "available_languages")
  List<int>? availableLanguages;
  @JsonKey(name: "direction")
  String? direction;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  GetStoriesDemoByIdModel({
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
    this.pages,
    this.accentAudioFiles,
    this.learningGoals,
    this.availableLanguages,
    this.direction,
    this.createdAt,
  });

  factory GetStoriesDemoByIdModel.fromJson(Map<String, dynamic> json) => _$GetStoriesDemoByIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStoriesDemoByIdModelToJson(this);
}

@JsonSerializable()
class AccentAudioFiles {
  @JsonKey(name: "ar-eg")
  AccentAudioFilesArEg? arEg;

  AccentAudioFiles({
    this.arEg,
  });

  factory AccentAudioFiles.fromJson(Map<String, dynamic> json) => _$AccentAudioFilesFromJson(json);

  Map<String, dynamic> toJson() => _$AccentAudioFilesToJson(this);
}

@JsonSerializable()
class AccentAudioFilesArEg {
  @JsonKey(name: "url")
  String? url;
  @JsonKey(name: "accent_name")
  String? accentName;

  AccentAudioFilesArEg({
    this.url,
    this.accentName,
  });

  factory AccentAudioFilesArEg.fromJson(Map<String, dynamic> json) => _$AccentAudioFilesArEgFromJson(json);

  Map<String, dynamic> toJson() => _$AccentAudioFilesArEgToJson(this);
}

@JsonSerializable()
class Page {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "page_number")
  int? pageNumber;
  @JsonKey(name: "text")
  Description? text;
  @JsonKey(name: "images")
  Description? images;
  @JsonKey(name: "accent_timings")
  AccentTimings? accentTimings;

  Page({
    this.id,
    this.pageNumber,
    this.text,
    this.images,
    this.accentTimings,
  });

  factory Page.fromJson(Map<String, dynamic> json) => _$PageFromJson(json);

  Map<String, dynamic> toJson() => _$PageToJson(this);
}

@JsonSerializable()
class AccentTimings {
  @JsonKey(name: "ar-eg")
  AccentTimingsArEg? arEg;

  AccentTimings({
    this.arEg,
  });

  factory AccentTimings.fromJson(Map<String, dynamic> json) => _$AccentTimingsFromJson(json);

  Map<String, dynamic> toJson() => _$AccentTimingsToJson(this);
}

@JsonSerializable()
class AccentTimingsArEg {
  @JsonKey(name: "audio_end")
  double? audioEnd;
  @JsonKey(name: "audio_start")
  double? audioStart;

  AccentTimingsArEg({
    this.audioEnd,
    this.audioStart,
  });

  factory AccentTimingsArEg.fromJson(Map<String, dynamic> json) => _$AccentTimingsArEgFromJson(json);

  Map<String, dynamic> toJson() => _$AccentTimingsArEgToJson(this);
}
