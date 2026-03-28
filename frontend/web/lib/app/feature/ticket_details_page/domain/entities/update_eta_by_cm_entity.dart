import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/comment_eta_by_cm_response_model.dart';

class CommentETAByCmEntity extends Equatable {
  final CommentEtaByCmResponseModel commentEtaByCmResponseModel;

  const CommentETAByCmEntity({required this.commentEtaByCmResponseModel});

  @override
  List<Object?> get props => [commentEtaByCmResponseModel];
}
