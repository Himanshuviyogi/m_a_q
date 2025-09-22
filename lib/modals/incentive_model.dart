class IncentiveModel {
  String? ranking;
  int? amount;


  IncentiveModel(
      {this.ranking,

        this.amount,});

  IncentiveModel.fromJson(Map<String, dynamic> json) {
    ranking = json['ranking'];
    amount = json['amount'];
  }



}

