class ProfileInfoModel {


  String? rank;
  String? email;
  String? name;
  String? userName;
  String? fatherName;
  String? lastName;
  String? phoneNo;
  String? fileUrl;
  String? instagram;
  String? facebook;
  String? twitter;
  String? linkedin;
  String? youtube;
  String? website;
  bool? isActive;
  String? countryCode;



  ProfileInfoModel({this.rank, this.email, this.name,
      this.userName, this.fatherName, this.lastName, this.phoneNo, this.fileUrl,
      this.instagram, this.facebook, this.twitter, this.linkedin, this.youtube,this.countryCode,
      this.website, this.isActive});






  ProfileInfoModel.fromJson(Map<String, dynamic> json) {
    rank = json['rank'];
    email = json['email'];
    name = json['name'];
    userName = json['userName'];
    fatherName = json['fatherName'];
    lastName = json['lastName'];
    phoneNo = json['phoneNo'];
    fileUrl = json['fileUrl'];
    instagram = json['instagram'];
    facebook = json['facebook'];
    twitter = json['twitter'];
    linkedin = json['linkedin'];
    youtube = json['youTube'];
    website = json['webSite'];
    isActive = json['isActive'];
    countryCode = json['countryCode'];
  }


}

