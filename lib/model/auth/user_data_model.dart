class UserDataModel {
  String? id;
  bool? isLogin;
  bool? isGuest;

  UserDataModel({this.id, this.isLogin, this.isGuest});

  UserDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isLogin = json['isLogin'];
    isGuest = json['isGuest'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isLogin': isLogin,
      'isGuest': isGuest,
    };
  }
}
