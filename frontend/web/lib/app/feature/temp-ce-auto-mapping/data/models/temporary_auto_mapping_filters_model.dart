import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

import '../../../../../commons/json_converters/int_converter.dart';
import '../../domain/entities/temporary_auto_mapping_filters.dart';

part 'temporary_auto_mapping_filters_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class TemporaryAutoMappingBankFilterModel extends TemporaryAutoMappingBankFilter {
  const TemporaryAutoMappingBankFilterModel({
    required super.bankName,
    required super.bankCount,
  });

  factory TemporaryAutoMappingBankFilterModel.fromJson(Map<String, dynamic> json) =>
      _$TemporaryAutoMappingBankFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryAutoMappingBankFilterModelToJson(this);

  factory TemporaryAutoMappingBankFilterModel.fromEntity(TemporaryAutoMappingBankFilter entity) {
    return TemporaryAutoMappingBankFilterModel(
      bankName: entity.bankName,
      bankCount: entity.bankCount,
    );
  }

  TemporaryAutoMappingBankFilter toEntity() {
    return TemporaryAutoMappingBankFilter(
      bankName: bankName,
      bankCount: bankCount,
    );
  }
}

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class TemporaryAutoMappingCityFilterModel extends TemporaryAutoMappingCityFilter {
  const TemporaryAutoMappingCityFilterModel({
    required super.cityName,
    required super.cityCount,
  });

  factory TemporaryAutoMappingCityFilterModel.fromJson(Map<String, dynamic> json) =>
      _$TemporaryAutoMappingCityFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryAutoMappingCityFilterModelToJson(this);

  factory TemporaryAutoMappingCityFilterModel.fromEntity(TemporaryAutoMappingCityFilter entity) {
    return TemporaryAutoMappingCityFilterModel(
      cityName: entity.cityName,
      cityCount: entity.cityCount,
    );
  }

  TemporaryAutoMappingCityFilter toEntity() {
    return TemporaryAutoMappingCityFilter(
      cityName: cityName,
      cityCount: cityCount,
    );
  }
}

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class TemporaryAutoMappingFiltersModel extends TemporaryAutoMappingFilters {
  @JsonKey(name: 'bank')
  @override
  final List<TemporaryAutoMappingBankFilterModel> bankFilters;
  
  @JsonKey(name: 'city')
  @override
  final List<TemporaryAutoMappingCityFilterModel> cityFilters;

  const TemporaryAutoMappingFiltersModel({
    this.bankFilters = const [],
    this.cityFilters = const [],
  }) : super(bankFilters: bankFilters, cityFilters: cityFilters);

  factory TemporaryAutoMappingFiltersModel.fromJson(Map<String, dynamic> json) =>
      _$TemporaryAutoMappingFiltersModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryAutoMappingFiltersModelToJson(this);

  factory TemporaryAutoMappingFiltersModel.fromEntity(TemporaryAutoMappingFilters entity) {
    return TemporaryAutoMappingFiltersModel(
      bankFilters: entity.bankFilters
          .map((e) => TemporaryAutoMappingBankFilterModel.fromEntity(e))
          .toList(),
      cityFilters: entity.cityFilters
          .map((e) => TemporaryAutoMappingCityFilterModel.fromEntity(e))
          .toList(),
    );
  }

  TemporaryAutoMappingFilters toEntity() {
    return TemporaryAutoMappingFilters(
      bankFilters: bankFilters.map((e) => e.toEntity()).toList(),
      cityFilters: cityFilters.map((e) => e.toEntity()).toList(),
    );
  }
}
