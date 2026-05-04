class PrescriptionItem {
  final String name;
  String dose;

  PrescriptionItem({
    required this.name,
    required this.dose,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'dose': dose,
    };
  }

  factory PrescriptionItem.fromJson(Map<String, dynamic> json) {
    return PrescriptionItem(
      name: json['name'],
      dose: json['dose'],
    );
  }
}
