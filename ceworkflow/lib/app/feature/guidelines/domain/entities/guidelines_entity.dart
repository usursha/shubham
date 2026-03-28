import 'package:equatable/equatable.dart';

class GuidelinesEntity extends Equatable {
  final String body;

  const GuidelinesEntity({required this.body});

  @override
  List<Object?> get props => [body];
}
