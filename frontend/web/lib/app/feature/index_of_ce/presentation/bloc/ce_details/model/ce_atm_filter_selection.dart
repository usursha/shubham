import 'package:equatable/equatable.dart';

class CEATMFilterSelection extends Equatable {
  final String? userId;

  final List<String> bank;
  final List<String> grade;
  final List<String> status;
  final List<String> uptimeStatus;

  // Optional common fields
  final String? searchText;

  final String? sortOption;
  final int? sortId;

  // Optional pagination (not used by the "without" method)
  final int pageNumber;
  final int pageSize;

  const CEATMFilterSelection({
    this.userId,
    this.bank = const [],
    this.grade = const [],
    this.status = const [],
    this.uptimeStatus = const [],
    this.sortOption,
    this.searchText,
    this.pageNumber = 1,
    this.pageSize = 10,
    this.sortId,
  });

  // Helpers
  String? _csv(List<String>? list) => (list == null || list.isEmpty) ? null : list.join(',');

  Map<String, dynamic> _baseJson() => <String, dynamic>{
        'userId': userId,
        'sortOption': sortOption,
        'bank': _csv(bank),
        'grade': _csv(grade),
        'status': _csv(status),
        'uptimeStatus': _csv(uptimeStatus),
      };

  // With pagination: includes pageNumber and pageSize
  Map<String, dynamic> toJsonWithPagination() {
    final map = <String, dynamic>{
      ..._baseJson(),
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'searchText': searchText,
    };
    return map;
  }

  // Without pagination: excludes pageNumber and pageSize
  Map<String, dynamic> toJsonWithoutPagination() {
    return _baseJson();
  }

  // Equatable
  @override
  List<Object?> get props => [
        userId,
        bank,
        grade,
        status,
        uptimeStatus,
        sortOption,
        searchText,
        pageNumber,
        pageSize,
        sortId,
      ];

  CEATMFilterSelection copyWith({
    String? userId,
    List<String>? bank,
    List<String>? grade,
    List<String>? status,
    List<String>? uptimeStatus,
    String? sortOption,
    String? searchText,
    int? pageNumber,
    int? pageSize,
    int? sortId,
  }) {
    return CEATMFilterSelection(
      userId: userId ?? this.userId,
      bank: bank ?? this.bank,
      grade: grade ?? this.grade,
      status: status ?? this.status,
      uptimeStatus: uptimeStatus ?? this.uptimeStatus,
      sortOption: sortOption ?? this.sortOption,
      searchText: searchText ?? this.searchText,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      sortId: sortId ?? this.sortId,
    );
  }

  int get activeFilterCount {
    int count = 0;

    if (bank.hasValue) count++;
    if (grade.hasValue) count++;
    if (status.hasValue) count++;
    if (uptimeStatus.hasValue) count++;

    final hasSort = (sortId != null) || (sortOption != null && sortOption!.trim().isNotEmpty);
    if (hasSort) count++;

    return count;
  }
}

extension _NonEmpty on List<String> {
  bool get hasValue => isNotEmpty;
}
