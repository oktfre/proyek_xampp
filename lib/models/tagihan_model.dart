class DokumenModel {
  final String title;
  final String description;
  final DateTime date;
  final String imagePath;
  final String type; // faktur | tagihan | barang_datang

  DokumenModel({
    required this.title,
    required this.description,
    required this.date,
    required this.imagePath,
    required this.type,
  });
}
