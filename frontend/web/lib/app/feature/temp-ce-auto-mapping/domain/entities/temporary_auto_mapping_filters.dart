import 'package:equatable/equatable.dart';

class TemporaryAutoMappingFilters extends Equatable {
  final List<TemporaryAutoMappingBankFilter> bankFilters;
  final List<TemporaryAutoMappingCityFilter> cityFilters;

  const TemporaryAutoMappingFilters({
    this.bankFilters = const [],
    this.cityFilters = const [],
  });

  @override
  List<Object?> get props => [bankFilters, cityFilters];
}

class TemporaryAutoMappingBankFilter extends Equatable {
  final String bankName;
  final int bankCount;

  const TemporaryAutoMappingBankFilter({
    required this.bankName,
    required this.bankCount,
  });

  @override
  List<Object?> get props => [bankName, bankCount];
}

class TemporaryAutoMappingCityFilter extends Equatable {
  final String cityName;
  final int cityCount;

  const TemporaryAutoMappingCityFilter({
    required this.cityName,
    required this.cityCount,
  });

  @override
  List<Object?> get props => [cityName, cityCount];
}
