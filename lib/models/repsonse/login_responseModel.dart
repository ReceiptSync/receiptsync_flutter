// models/user_model.dart
import 'dart:convert';


class LoginApiResponseModel {
  int? status;
  String? msg;
  UserModel? data;

  LoginApiResponseModel({
    this.status,
    this.msg,
    this.data,
  });

  factory LoginApiResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginApiResponseModel(
      status: json["status"],
      msg: json["msg"],
      data: json["data"] != null ? UserModel.fromJson(json["data"]) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "msg": msg,
      "data": data?.toJson(),
    };
  }

  String toJsonString() => jsonEncode(toJson());
}




class UserModel {
  int? id;
  String? email;
  String? userName;
  String? fullName;
  String? loginType;
  String? googleAuthToken;
  String? googleAccessToken;
  String? googleRefreshToken;
  String? firebaseToken;
  bool? isGoogleConnected;
  String? createdDatime;
  String? profileStatus;
  String? currency;
  bool? isNotification;
  ApiToken? apiToken;

  UserModel(
      {this.id,
        this.email,
        this.userName,
        this.fullName,
        this.loginType,
        this.googleAuthToken,
        this.googleAccessToken,
        this.googleRefreshToken,
        this.firebaseToken,
        this.isGoogleConnected,
        this.createdDatime,
        this.profileStatus,
        this.currency,
        this.isNotification,
        this.apiToken});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    userName = json['user_name'];
    fullName = json['full_name'];
    loginType = json['login_type'];
    googleAuthToken = json['google_auth_token'];
    googleAccessToken = json['google_access_token'];
    googleRefreshToken = json['google_refresh_token'];
    firebaseToken = json['firebase_token'];
    isGoogleConnected = json['is_google_connected'];
    createdDatime = json['created_datime'];
    profileStatus = json['profile_status'];
    currency = json['currency'];
    isNotification = json['is_notification'];
    apiToken = json['api_token'] != null
        ? new ApiToken.fromJson(json['api_token'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['user_name'] = this.userName;
    data['full_name'] = this.fullName;
    data['login_type'] = this.loginType;
    data['google_auth_token'] = this.googleAuthToken;
    data['google_access_token'] = this.googleAccessToken;
    data['google_refresh_token'] = this.googleRefreshToken;
    data['firebase_token'] = this.firebaseToken;
    data['is_google_connected'] = this.isGoogleConnected;
    data['created_datime'] = this.createdDatime;
    data['profile_status'] = this.profileStatus;
    data['currency'] = this.currency;
    data['is_notification'] = this.isNotification;
    if (this.apiToken != null) {
      data['api_token'] = this.apiToken!.toJson();
    }
    return data;
  }
}

class ApiToken {
  String? refresh;
  String? access;

  ApiToken({this.refresh, this.access});

  ApiToken.fromJson(Map<String, dynamic> json) {
    refresh = json['refresh'];
    access = json['access'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['refresh'] = this.refresh;
    data['access'] = this.access;
    return data;
  }
}
