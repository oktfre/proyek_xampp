class FakturModel {
  final int id;
  final String title;
  final String description;
  final String image;
  final String type;
  final DateTime createdAt;

  FakturModel({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.type,
    required this.createdAt,
  });

  factory FakturModel.fromJson(Map<String, dynamic> json) {
    return FakturModel(
      id: int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      type: json['type'] ?? 'faktur',
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
