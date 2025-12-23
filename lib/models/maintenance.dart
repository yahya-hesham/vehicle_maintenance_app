class Maintenance {
  final int? id;
  final String description;

  Maintenance({this.id, required this.description});
  factory Maintenance.fromJson(Map<String, dynamic> json) {
    return Maintenance(id: json['id'], description: json['description'] ?? '');
  }
}
