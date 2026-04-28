import 'package:json_annotation/json_annotation.dart';
part 'switch_to_child_model.g.dart';

@JsonSerializable()
class SwitchToChildModel {
  @JsonKey(name: "child")
  Child? child;
  @JsonKey(name: "parent")
  Parent? parent;
  @JsonKey(name: "dashboard")
  Dashboard? dashboard;
  @JsonKey(name: "access")
  String? access;
  @JsonKey(name: "refresh")
  String? refresh;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "is_default_child")
  bool? isDefaultChild;

  SwitchToChildModel({
    this.child,
    this.parent,
    this.dashboard,
    this.access,
    this.refresh,
    this.message,
    this.isDefaultChild,
  });

  factory SwitchToChildModel.fromJson(Map<String, dynamic> json) =>
      _$SwitchToChildModelFromJson(json);

  Map<String, dynamic> toJson() => _$SwitchToChildModelToJson(this);
}

@JsonSerializable()
class Child {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "display_name")
  String? displayName;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "birth_date")
  dynamic birthDate;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "animal_code")
  String? animalCode;
  @JsonKey(name: "animal_code_display")
  String? animalCodeDisplay;
  @JsonKey(name: "level")
  int? level;
  @JsonKey(name: "points")
  int? points;
  @JsonKey(name: "total_points_earned")
  int? totalPointsEarned;
  @JsonKey(name: "active_prize")
  dynamic activePrize;
  @JsonKey(name: "prize_points_goal")
  int? prizePointsGoal;
  @JsonKey(name: "prize")
  dynamic prize;
  @JsonKey(name: "created_at")
  DateTime? createdAt;

  Child({
    this.id,
    this.name,
    this.displayName,
    this.avatar,
    this.birthDate,
    this.gender,
    this.animalCode,
    this.animalCodeDisplay,
    this.level,
    this.points,
    this.totalPointsEarned,
    this.activePrize,
    this.prizePointsGoal,
    this.prize,
    this.createdAt,
  });

  factory Child.fromJson(Map<String, dynamic> json) => _$ChildFromJson(json);

  Map<String, dynamic> toJson() => _$ChildToJson(this);
}

@JsonSerializable()
class Dashboard {
  @JsonKey(name: "child_name")
  String? childName;
  @JsonKey(name: "has_prize")
  bool? hasPrize;
  @JsonKey(name: "prize")
  dynamic prize;
  @JsonKey(name: "points")
  int? points;
  @JsonKey(name: "streak_days")
  int? streakDays;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "goal_message")
  GoalMessage? goalMessage;

  Dashboard({
    this.childName,
    this.hasPrize,
    this.prize,
    this.points,
    this.streakDays,
    this.message,
    this.goalMessage,
  });

  factory Dashboard.fromJson(Map<String, dynamic> json) =>
      _$DashboardFromJson(json);

  Map<String, dynamic> toJson() => _$DashboardToJson(this);
}

@JsonSerializable()
class GoalMessage {
  @JsonKey(name: "ar")
  String? ar;
  @JsonKey(name: "en")
  String? en;

  GoalMessage({this.ar, this.en});

  factory GoalMessage.fromJson(Map<String, dynamic> json) =>
      _$GoalMessageFromJson(json);

  Map<String, dynamic> toJson() => _$GoalMessageToJson(this);
}

@JsonSerializable()
class Parent {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "username")
  String? username;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  @JsonKey(name: "avatar")
  dynamic avatar;
  @JsonKey(name: "role")
  String? role;
  @JsonKey(name: "country")
  dynamic country;
  @JsonKey(name: "preferred_language")
  dynamic preferredLanguage;
  @JsonKey(name: "preferred_currency")
  dynamic preferredCurrency;
  @JsonKey(name: "preferred_language_code")
  dynamic preferredLanguageCode;
  @JsonKey(name: "preferred_language_name")
  dynamic preferredLanguageName;
  @JsonKey(name: "is_email_verified")
  bool? isEmailVerified;
  @JsonKey(name: "is_phone_verified")
  bool? isPhoneVerified;
  @JsonKey(name: "children_count")
  int? childrenCount;
  @JsonKey(name: "date_joined")
  DateTime? dateJoined;
  @JsonKey(name: "last_login")
  dynamic lastLogin;

  Parent({
    this.id,
    this.username,
    this.email,
    this.phone,
    this.firstName,
    this.lastName,
    this.avatar,
    this.role,
    this.country,
    this.preferredLanguage,
    this.preferredCurrency,
    this.preferredLanguageCode,
    this.preferredLanguageName,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.childrenCount,
    this.dateJoined,
    this.lastLogin,
  });

  factory Parent.fromJson(Map<String, dynamic> json) => _$ParentFromJson(json);

  Map<String, dynamic> toJson() => _$ParentToJson(this);
}
