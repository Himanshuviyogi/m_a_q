class ReferralModel {
  bool? isActive;
  int? userId;
  String? name;
  String? userName;
  String? email;
  String? rank;
  int? totalTeam;
  int? commission;

  ReferralModel(
      {this.isActive,
        this.name,
        this.userName,
        this.email,
        this.userId,
        this.commission,
        this.rank,
        this.totalTeam,});

  ReferralModel.fromJson(Map<String, dynamic> json) {
    isActive = json['isActive'];
    name = json['name'];
    userId = json['userId'];
    userName = json['userName'];
    email = json['email'];
    totalTeam = json['totalTeam'];
    rank = json['rank'];
    commission = json['commissionPer'];
  }


}

