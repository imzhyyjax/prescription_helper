class Herb {
  final String name;
  final String defaultDose;
  final String category;

  Herb({
    required this.name,
    required this.defaultDose,
    required this.category,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'defaultDose': defaultDose,
      'category': category,
    };
  }

  factory Herb.fromJson(Map<String, dynamic> json) {
    return Herb(
      name: json['name'],
      defaultDose: json['defaultDose'],
      category: json['category'],
    );
  }
}
