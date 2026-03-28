import 'package:equatable/equatable.dart';

class CeWiseReportSearchEntity extends Equatable {
  final List<String> searchList;

  const CeWiseReportSearchEntity({required this.searchList});

  @override
  List<Object?> get props => [searchList];
}
