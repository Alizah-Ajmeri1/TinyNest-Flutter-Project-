class CatgegoryModel {
  final String catgId;
  final String catgName;
  final String catgImage;
  final String section;

  CatgegoryModel({
    required this.catgId,
    required this.catgName,
    required this.catgImage,
    required this.section,
  });

  Map<String, dynamic> toMap() {
    return {
      'catgId': catgId,
      'catgName': catgName,
      'catgImage': catgImage,
      'section': section, 
    };
  }

  factory CatgegoryModel.fromMap(Map<String, dynamic> json) {
    return CatgegoryModel(
      catgId: json['catgId'],
      catgName: json['catgName'],
      catgImage: json['catgImage'] ?? "",
      section: json['section'] ?? "general", 
    );
  }
}