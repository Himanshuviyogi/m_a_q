class NewsInfoModel {
  String? nameOfNews;
  int? newsId;
  String? urlLink;
  String? dateTime;
  String? description;




  NewsInfoModel(
      {this.nameOfNews,
        this.urlLink,
        this.dateTime,
        this.description,
        this.newsId,});

  NewsInfoModel.fromJson(Map<String, dynamic> json) {
    nameOfNews = json['nameOfNews'];
    urlLink = json['urlLink'];
    newsId = json['newsId'];
    dateTime = json['dateTime'];
    description = json['description'];
  }


}

