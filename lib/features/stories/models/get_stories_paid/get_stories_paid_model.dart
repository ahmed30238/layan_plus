import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'get_stories_paid_model.g.dart';

List<GetStoriesPaidModel> getStoriesPaidModelFromJson(String str) =>
    List<GetStoriesPaidModel>.from(
      json.decode(str).map((x) => GetStoriesPaidModel.fromJson(x)),
    );

String getStoriesPaidModelToJson(List<GetStoriesPaidModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable()
class GetStoriesPaidModel {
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

  GetStoriesPaidModel({
    this.id,
    this.name,
    this.label,
    this.thumbnail,
    this.linkedAdventureId,
  });

  factory GetStoriesPaidModel.fromJson(Map<String, dynamic> json) =>
      _$GetStoriesPaidModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStoriesPaidModelToJson(this);
}
