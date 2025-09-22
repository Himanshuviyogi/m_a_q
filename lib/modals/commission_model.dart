class CommissionModel {
  String? walletAddress;
  int? userId;
  String? name;
  String? dateTime;
  String? status;
  int? amount;
  int? commissionPer;

  CommissionModel(
      {this.walletAddress,
        this.name,
        this.dateTime,
        this.status,
        this.userId,
        this.commissionPer,
        this.amount,});

  CommissionModel.fromJson(Map<String, dynamic> json) {
    walletAddress = json['walletAddress'];
    name = json['name'];
    userId = json['userId'];
    dateTime = json['date'];
    status = json['status'];
    amount = json['amount'];
    commissionPer = json['commissionPer'];
  }



}

