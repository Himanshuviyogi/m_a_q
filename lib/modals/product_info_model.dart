class ProductInfoModel {
  String? nameOfBusiness;
  int? productId;
  String? urlLink;
  String? dateTime;
  String? description;
  String? thumbnail;


  ProductInfoModel(
      {this.nameOfBusiness,
        this.urlLink,
        this.dateTime,
        this.description,
        this.thumbnail,
        this.productId,});

  ProductInfoModel.fromJson(Map<String, dynamic> json) {
    nameOfBusiness = json['nameOfBusiness'];
    urlLink = json['urlLink'];
    productId = json['productId'];
    dateTime = json['dateTime'];
    thumbnail = json['thumbnail'];
    description = json['description'];
  }


}

