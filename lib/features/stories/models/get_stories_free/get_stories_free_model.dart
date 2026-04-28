import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_stories_free_model.g.dart';

List<GetStoriesFreeModel> getStoriesFreeModelFromJson(String str) =>
    List<GetStoriesFreeModel>.from(
      json.decode(str).map((x) => GetStoriesFreeModel.fromJson(x)),
    );

String getStoriesFreeModelToJson(List<GetStoriesFreeModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetStoriesFreeModel {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "thumbnail")
  String? thumbnail;
  @JsonKey(name: "linked_adventure_id")
  int? linkedAdventureId;

  GetStoriesFreeModel({
    this.id,
    this.name,
    this.label,
    this.thumbnail,
    this.linkedAdventureId,
  });

  factory GetStoriesFreeModel.fromJson(Map<String, dynamic> json) =>
      _$GetStoriesFreeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStoriesFreeModelToJson(this);
}
