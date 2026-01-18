class DokumenModel {
  final int id;
  final String title;
  final String description;
  final String image;
  final String type;
  final DateTime createdAt;

  DokumenModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.type,
    required this.createdAt,
  });

  factory DokumenModel.fromJson(Map<String, dynamic> json) {
    return DokumenModel(
      id: int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      type: json['type'] ?? 'faktur',
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
