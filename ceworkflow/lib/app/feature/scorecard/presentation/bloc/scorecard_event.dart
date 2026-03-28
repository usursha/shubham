
import 'package:equatable/equatable.dart';

class ScoreCardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ScoreCardLoadEvent extends ScoreCardEvent {
  ScoreCardLoadEvent();
}

class ScoreCardPanelToggleEvent extends ScoreCardEvent {
  final bool isPanelOpen;
  ScoreCardPanelToggleEvent({required this.isPanelOpen});
}
