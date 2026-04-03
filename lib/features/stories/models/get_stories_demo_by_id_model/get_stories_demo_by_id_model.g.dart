// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_stories_demo_by_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStoriesDemoByIdModel _$GetStoriesDemoByIdModelFromJson(
  Map<String, dynamic> json,
) => GetStoriesDemoByIdModel(
  id: json['id'] as String?,
  title: json['title'] == null
      ? null
      : Description.fromJson(json['title'] as Map<String, dynamic>),
  subtitle: json['subtitle'] == null
      ? null
      : Description.fromJson(json['subtitle'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : Description.fromJson(json['description'] as Map<String, dynamic>),
  imageUrl: json['image_url'] as String?,
  heroCoverImageUrl: json['hero_cover_image_url'] as String?,
  heroCoverPortraitUrl: json['hero_cover_portrait_url'] as String?,
  heroCoverTabletUrl: json['hero_cover_tablet_url'] as String?,
  heroCoverSquareUrl: json['hero_cover_square_url'] as String?,
  detailCoverImageUrl: json['detail_cover_image_url'] as String?,
  type: json['type'] as String?,
  category: json['category'],
  linkedAdventureId: (json['linked_adventure_id'] as num?)?.toInt(),
  isFree: json['is_free'] as bool?,
  isNew: json['is_new'] as bool?,
  isDemo: json['is_demo'] as bool?,
  publishStatus: json['publish_status'] as String?,
  creationStatus: json['creation_status'] as String?,
  isCompleted: json['is_completed'] as bool?,
  publishAt: json['publish_at'] == null
      ? null
      : DateTime.parse(json['publish_at'] as String),
  points: (json['points'] as num?)?.toInt(),
  pages: (json['pages'] as List<dynamic>?)
      ?.map((e) => Page.fromJson(e as Map<String, dynamic>))
      .toList(),
  accentAudioFiles: json['accent_audio_files'] == null
      ? null
      : AccentAudioFiles.fromJson(
          json['accent_audio_files'] as Map<String, dynamic>,
        ),
  learningGoals: json['learning_goals'] as List<dynamic>?,
  availableLanguages: (json['available_languages'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  direction: json['direction'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$GetStoriesDemoByIdModelToJson(
  GetStoriesDemoByIdModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'image_url': instance.imageUrl,
  'hero_cover_image_url': instance.heroCoverImageUrl,
  'hero_cover_portrait_url': instance.heroCoverPortraitUrl,
  'hero_cover_tablet_url': instance.heroCoverTabletUrl,
  'hero_cover_square_url': instance.heroCoverSquareUrl,
  'detail_cover_image_url': instance.detailCoverImageUrl,
  'type': instance.type,
  'category': instance.category,
  'linked_adventure_id': instance.linkedAdventureId,
  'is_free': instance.isFree,
  'is_new': instance.isNew,
  'is_demo': instance.isDemo,
  'publish_status': instance.publishStatus,
  'creation_status': instance.creationStatus,
  'is_completed': instance.isCompleted,
  'publish_at': instance.publishAt?.toIso8601String(),
  'points': instance.points,
  'pages': instance.pages,
  'accent_audio_files': instance.accentAudioFiles,
  'learning_goals': instance.learningGoals,
  'available_languages': instance.availableLanguages,
  'direction': instance.direction,
  'created_at': instance.createdAt?.toIso8601String(),
};

AccentAudioFiles _$AccentAudioFilesFromJson(Map<String, dynamic> json) =>
    AccentAudioFiles(
      arEg: json['ar-eg'] == null
          ? null
          : AccentAudioFilesArEg.fromJson(
              json['ar-eg'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AccentAudioFilesToJson(AccentAudioFiles instance) =>
    <String, dynamic>{'ar-eg': instance.arEg};

AccentAudioFilesArEg _$AccentAudioFilesArEgFromJson(
  Map<String, dynamic> json,
) => AccentAudioFilesArEg(
  url: json['url'] as String?,
  accentName: json['accent_name'] as String?,
);

Map<String, dynamic> _$AccentAudioFilesArEgToJson(
  AccentAudioFilesArEg instance,
) => <String, dynamic>{'url': instance.url, 'accent_name': instance.accentName};

Page _$PageFromJson(Map<String, dynamic> json) => Page(
  id: json['id'] as String?,
  pageNumber: (json['page_number'] as num?)?.toInt(),
  text: json['text'] == null
      ? null
      : Description.fromJson(json['text'] as Map<String, dynamic>),
  images: json['images'] == null
      ? null
      : Description.fromJson(json['images'] as Map<String, dynamic>),
  accentTimings: json['accent_timings'] == null
      ? null
      : AccentTimings.fromJson(json['accent_timings'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PageToJson(Page instance) => <String, dynamic>{
  'id': instance.id,
  'page_number': instance.pageNumber,
  'text': instance.text,
  'images': instance.images,
  'accent_timings': instance.accentTimings,
};

AccentTimings _$AccentTimingsFromJson(Map<String, dynamic> json) =>
    AccentTimings(
      arEg: json['ar-eg'] == null
          ? null
          : AccentTimingsArEg.fromJson(json['ar-eg'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccentTimingsToJson(AccentTimings instance) =>
    <String, dynamic>{'ar-eg': instance.arEg};

AccentTimingsArEg _$AccentTimingsArEgFromJson(Map<String, dynamic> json) =>
    AccentTimingsArEg(
      audioEnd: (json['audio_end'] as num?)?.toDouble(),
      audioStart: (json['audio_start'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$AccentTimingsArEgToJson(AccentTimingsArEg instance) =>
    <String, dynamic>{
      'audio_end': instance.audioEnd,
      'audio_start': instance.audioStart,
    };
