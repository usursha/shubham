import 'package:equatable/equatable.dart';

class CePermanentMappingSubmitEntity extends Equatable {
  final String message;

  const CePermanentMappingSubmitEntity({required this.message});

  @override
  List<Object?> get props => [message];
}
