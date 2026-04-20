class HistoricalCharacter {
  final String name;
  final String description;

  HistoricalCharacter({
    required this.name,
    required this.description,
  });

  factory HistoricalCharacter.fromJson(Map<String, dynamic> json) {
    return HistoricalCharacter(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
