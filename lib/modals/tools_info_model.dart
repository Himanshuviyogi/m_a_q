class ToolsInfoModel {
  String? nameOfTool;
  int? toolId;
  String? urlLink;
  String? thumbnail;
  String? dateTime;
  String? description;

  ToolsInfoModel(
      {this.nameOfTool,
        this.urlLink,
        this.dateTime,
        this.description,
        this.thumbnail,
        this.toolId,});

  ToolsInfoModel.fromJson(Map<String, dynamic> json) {
    nameOfTool = json['nameOfTool'];
    urlLink = json['urlLink'];
    toolId = json['toolId'];
    thumbnail = json['thumbnail'];
    dateTime = json['dateTime'];
    description = json['description'];
  }


}

