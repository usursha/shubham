import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
part 'team_lb_filter_model.g.dart';

@JsonSerializable()
class TeamLbFilter {
  @JsonKey(name: "targetRange")
  final MinMaxValues targetRange;
  @JsonKey(name: "sortFilterData")
  final List<SortingData> sortFilterData;

  TeamLbFilter({
    required this.targetRange,
    required this.sortFilterData,
  });

  TeamLbFilter copyWith({
    List<SortingData>? sortFilterData,
    MinMaxValues? targetRange,
  }) =>
      TeamLbFilter(
        sortFilterData: sortFilterData ?? this.sortFilterData,
        targetRange: targetRange ?? this.targetRange,
      );

  factory TeamLbFilter.fromJson(Map<String, dynamic> json) => _$TeamLbFilterFromJson(json);

  Map<String, dynamic> toJson() => _$TeamLbFilterToJson(this);
}
