class UserModel {
  String? id;
  String? name;
  String? email;
  String? profileImage;
  String? phone;
  String? about;
  String? createdAt;
  String? lastOnlineStatus;
  String? status;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.profileImage,
    this.phone,
    this.about,
    this.createdAt,
    this.lastOnlineStatus,
    this.status,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    email = json["email"];
    profileImage = json["profileImage"];
    phone = json["phone"];
    about = json["about"];
    createdAt = json["CreatedAt"];
    lastOnlineStatus = json["LastOnlineStatus"];
    status = json["Status"];
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "profileImage": profileImage,
      "phone": phone,
      "about": about,
      "CreatedAt": createdAt,
      "LastOnlineStatus": lastOnlineStatus,
      "Status": status,
    };
  }
}
