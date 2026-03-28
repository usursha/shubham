

import 'package:ceworkflow/app/feature/guidelines/domain/entities/guidelines_entity.dart';
import 'package:ceworkflow/app/feature/scorecard/domain/entities/scorecard_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class ScoreCardState extends Equatable {
  final BlocStatus status;
  final String errorMsg;
  final ScoreCardEntity? scoreCardEntity;
  final bool isScoreCardPanelOpen;

  const ScoreCardState({
    this.status = BlocStatus.initial,
    this.errorMsg = '',
    this.scoreCardEntity,
    this.isScoreCardPanelOpen = false
  });

  @override
  List<Object?> get props => [
    status,
    scoreCardEntity,
    errorMsg,
    isScoreCardPanelOpen
  ];

  ScoreCardState copyWith({
    BlocStatus? status,
    String? errorMsg,
    ScoreCardEntity? scoreCardEntity,
    bool? isScoreCardPanelOpen
  }) {
    return ScoreCardState(
      status: status ?? this.status,
      scoreCardEntity: scoreCardEntity ?? this.scoreCardEntity,
      errorMsg: errorMsg ?? this.errorMsg,
      isScoreCardPanelOpen: isScoreCardPanelOpen ?? this.isScoreCardPanelOpen,
    );
  }
}

