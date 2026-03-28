import 'package:monitoring/features/home/data/models/login_history_model.dart';

extension DynamicExtensions on LoginHistory {
  List<History> get historyReversed => history.reversed.toList();
}
