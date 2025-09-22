class ActivationModel {
  String? transactionHash;
  int? amount;
  int? totalEarningAmount;
  String? contractAddress;
  String? date;
  bool? isActive;





  ActivationModel(
      {this.transactionHash,
      this.amount,
      this.totalEarningAmount,
      this.contractAddress,
      this.date,
      this.isActive});


  ActivationModel.fromJson(Map<String, dynamic> json) {
    isActive = json['isActive'];
    contractAddress = json['contractAddress'];
    transactionHash = json['transactionHash'];
    amount = json['amount'];
    date = json['date'];
    totalEarningAmount = json['totalEarningAmount'];
  }



}

