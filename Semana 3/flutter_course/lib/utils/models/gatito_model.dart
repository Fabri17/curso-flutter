class GatitoModel {
  final String id;
  final String imageUrl;
  final double width;
  final double height;

  GatitoModel({
    required this.id,
    required this.imageUrl,
    required this.width,
    required this.height,
  });

  factory GatitoModel.fromJson(Map<String, dynamic> json) {
    var gatito = GatitoModel(
      id: json['id'],
      imageUrl: json['url'],
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
    );

    return gatito;
  }
}
