import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/customer_remark_response_model.dart';

class CustomerRemarkEntity extends Equatable {
  final List<CustomerRemarkResponseModel> remarkLis;

  const CustomerRemarkEntity({required this.remarkLis});

  @override
  List<Object?> get props => [remarkLis];
}
