import 'package:equatable/equatable.dart';

class AbsentRequestSubmitLeaveEntity extends Equatable {
  final String message;

  const AbsentRequestSubmitLeaveEntity({required this.message});

  @override
  List<Object?> get props => [message];
}
