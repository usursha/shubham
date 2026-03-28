import 'package:equatable/equatable.dart';

class IndexOfTicketsSearchSuggestionEntity extends Equatable {
  final List<String>? searchList;

  const IndexOfTicketsSearchSuggestionEntity({required this.searchList});

  @override
  List<Object?> get props => [searchList];
}
