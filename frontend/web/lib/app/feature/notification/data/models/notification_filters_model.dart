import 'package:json_annotation/json_annotation.dart';

import '../../../atm_details/data/models/ticket_filter_model.dart';
import '../../domain/entities/notification_filters.dart';

part 'notification_filters_model.g.dart';

@JsonSerializable()
class NotificationFiltersModel extends NotificationFilters {
  @override
  final List<SortOptionModel> sortOptions;
  @override
  final List<CreationDateOptionModel> creationDateOptions;

  const NotificationFiltersModel({required this.sortOptions, required this.creationDateOptions})
      : super(creationDateOptions: creationDateOptions, sortOptions: sortOptions);

 
  factory NotificationFiltersModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationFiltersModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationFiltersModelToJson(this);     
}
