import 'package:ceworkflow/app/data/enums/search_type_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchItemCardWidget extends ConsumerStatefulWidget {
  SearchTypeEnum  searchTypeEnum;
  SearchItemCardWidget({super.key, required this.searchTypeEnum});

  @override
  ConsumerState<SearchItemCardWidget> createState() => _SearchItemCardWidgetState();
}

class _SearchItemCardWidgetState extends ConsumerState<SearchItemCardWidget> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
