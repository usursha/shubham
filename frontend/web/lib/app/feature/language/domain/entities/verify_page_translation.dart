import 'package:equatable/equatable.dart';

class VerifyPageTranslation extends Equatable {
  final String totp;

  const VerifyPageTranslation({
    required this.totp,
  });

  @override
  List<Object?> get props => [totp];
}