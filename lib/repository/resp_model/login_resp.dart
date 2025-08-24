// To parse this JSON data, do
//
//     final loginResp = loginRespFromJson(jsonString);

import 'dart:convert';

LoginResp loginRespFromJson(String str) => LoginResp.fromJson(json.decode(str));

String loginRespToJson(LoginResp data) => json.encode(data.toJson());

class LoginResp {
  LoginUser? data;
  String? message;

  LoginResp({
    this.data,
    this.message,
  });

  factory LoginResp.fromJson(Map<String, dynamic> json) => LoginResp(
    data: json["data"] == null ? null : LoginUser.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "data": data?.toJson(),
    "message": message,
  };
}

class LoginUser {
  String? userId;
  String? email;
  String? fullName;
  String? role;
  bool? isActive;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? profileUrl;

  LoginUser({
    this.userId,
    this.email,
    this.fullName,
    this.role,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.profileUrl,
  });

  factory LoginUser.fromJson(Map<String, dynamic> json) => LoginUser(
    userId: json["user_id"],
    email: json["email"],
    fullName: json["full_name"],
    role: json["role"],
    isActive: json["is_active"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    deletedAt: json["deleted_at"],
    profileUrl: json["profile_url"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "email": email,
    "full_name": fullName,
    "role": role,
    "is_active": isActive,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "deleted_at": deletedAt,
    "profile_url": profileUrl,
  };
}
