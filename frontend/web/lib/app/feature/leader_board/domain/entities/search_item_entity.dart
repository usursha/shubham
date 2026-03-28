import 'package:equatable/equatable.dart';

import '../../data/models/search_items_response.dart';

class SearchItemEntity extends Equatable{

  final List<SearchItemsResponse> searchItemDataList;

  const SearchItemEntity({required this.searchItemDataList});

  @override
  List<Object?> get props => [searchItemDataList];

}