class AtmStatus {
  final int? upAtmCount;
  final int? downAtmCount;
  final int? totalAtm;

  AtmStatus({
    this.upAtmCount,
    this.downAtmCount,
    this.totalAtm,
  });

  factory AtmStatus.fromJson(Map<String, dynamic> json) {
    return AtmStatus(
      upAtmCount: json['upAtm'] ?? '',
      downAtmCount: json['downAtm'] ?? '',
      totalAtm: json['totalAtm'] ?? '',
    );
  }
}
