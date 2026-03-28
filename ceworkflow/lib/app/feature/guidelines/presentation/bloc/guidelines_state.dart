

import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class GuidelinesState extends Equatable {
  final BlocStatus status;
  final String errorMsg;
  final GuidelinesEntity? guidelinesEntity;

  const GuidelinesState({
    this.status = BlocStatus.initial,
    this.errorMsg = '',
    this.guidelinesEntity,
  });

  @override
  List<Object?> get props => [
    status,
    guidelinesEntity,
    errorMsg,
  ];

  GuidelinesState copyWith({
    BlocStatus? status,
    String? errorMsg,
    GuidelinesEntity? guidelinesEntity,
  }) {
    return GuidelinesState(
      status: status ?? this.status,
      guidelinesEntity: guidelinesEntity ?? this.guidelinesEntity,
      errorMsg: errorMsg ?? this.errorMsg,
    );
  }
}

