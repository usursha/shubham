import 'package:equatable/equatable.dart';

class ForgotPasswordTranslation extends Equatable {
  final String requestPasswordReset;
  final String userId;

  const ForgotPasswordTranslation({
    required this.requestPasswordReset,
    required this.userId,
  });

  @override
  List<Object?> get props => [
        requestPasswordReset,
        userId,
      ];
}