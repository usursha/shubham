class StatusCounts {
  final int openCount;
  final int updatedCount;
  final int timedOutCount;
  final int closedCount;

  StatusCounts({
    required this.openCount,
    required this.updatedCount,
    required this.timedOutCount,
    required this.closedCount,
  });

  factory StatusCounts.fromJson(Map<String, dynamic> json) {
    return StatusCounts(
      openCount: json['openCount'] ?? 0,
      updatedCount: json['updatedCount'] ?? 0,
      timedOutCount: json['timedOutCount'] ?? 0,
      closedCount: json['closedCount'] ?? 0,
    );
  }
}
