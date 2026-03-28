import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

abstract class CommonState extends Equatable {
  final BlocStatus status;
  final String errorMsg;

  const CommonState({
    this.status = BlocStatus.initial,
    this.errorMsg = '',
  });
}
