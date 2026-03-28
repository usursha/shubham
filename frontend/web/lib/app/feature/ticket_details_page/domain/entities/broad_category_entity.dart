import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/broad_category_response_model.dart';

class BroadCategoryEntity extends Equatable {
  final dynamic selectedCategory;
  final List<BroadCategoryDto> broadCategoryDtos;

  const BroadCategoryEntity(
      {required this.selectedCategory, required this.broadCategoryDtos});

  @override
  List<Object?> get props => [selectedCategory, broadCategoryDtos];
}
