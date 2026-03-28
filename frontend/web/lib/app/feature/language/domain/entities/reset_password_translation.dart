import 'package:equatable/equatable.dart';

class ResetPasswordTranslation extends Equatable {
  final String forgotPassword;
  final String newPassword;

  const ResetPasswordTranslation({
    required this.forgotPassword,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [
        forgotPassword,
        newPassword,
      ];
}