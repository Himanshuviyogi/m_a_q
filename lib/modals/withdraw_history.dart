class WithdrawalHistoryModel {
  String? walletAddress;
  int? userId;
  String? name;
  String? dateTime;
  String? status;
  String? transactionHash;
  int? amount;
  int? remainingAmount;

  WithdrawalHistoryModel(
      {this.walletAddress,
        this.name,
        this.dateTime,
        this.status,
        this.transactionHash,
        this.userId,
        this.remainingAmount,
        this.amount,});

  WithdrawalHistoryModel.fromJson(Map<String, dynamic> json) {
    walletAddress = json['walletAddress'];
    name = json['name'];
    userId = json['userId'];
    dateTime = json['date'];
    status = json['status'];
    transactionHash = json['transactionHash'] ;
    amount = json['amount'].round();
    remainingAmount = json['remainingAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['walletAddress'] = this.walletAddress;
    data['name'] = this.name;
    data['userId'] = this.userId;
    data['date'] = this.dateTime;
    data['status'] = this.status;
    data['transactionHash'] = this.transactionHash;
    data['amount'] = this.amount;
    data['remainingAmount'] = this.remainingAmount;
    return data;
  }
}

