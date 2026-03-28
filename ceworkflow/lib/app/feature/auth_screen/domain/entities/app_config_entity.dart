import 'package:ceworkflow/app/feature/auth_screen/data/models/app_config_response_model.dart';
import 'package:equatable/equatable.dart';

class AppConfigEntity extends Equatable {
  final AppConfigScreenResponseModel appConfigScreenResponseModel;

  const AppConfigEntity({required this.appConfigScreenResponseModel});

  @override
  List<Object?> get props => [appConfigScreenResponseModel];
}
