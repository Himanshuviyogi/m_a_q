class WalletHistoryModel {
  String? amountStatus;
  String? dateTime;
  String? status;
  int? amount;
  WalletHistoryModel(
      {
        this.amountStatus,
        this.dateTime,
        this.status,
        this.amount,});

  WalletHistoryModel.fromJson(Map<String, dynamic> json) {
    amountStatus = json['amountStatus'];
    dateTime = json['date'];
    status = json['status'];
    amount = json['amount'];
  }
}

