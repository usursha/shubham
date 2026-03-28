class NumberOfCesModel {
  final int? id;
  final String? totalNoCe;
  final String? activeCe;
  final String? inactiveCe;

  NumberOfCesModel({
    this.id,
    this.totalNoCe,
    this.activeCe,
    this.inactiveCe,
  });

  factory NumberOfCesModel.fromJson(Map<String, dynamic> json) {
    return NumberOfCesModel(
      id: json['id'] ?? 0,
      totalNoCe: json['totalNoCe'] ?? 0,
      activeCe: json['activeCe'] ?? 0,
      inactiveCe: json['inactiveCe'] ?? 0,
    );
  }
}
