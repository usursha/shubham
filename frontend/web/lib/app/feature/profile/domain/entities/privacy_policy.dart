import 'package:equatable/equatable.dart';

class PrivacyPolicy extends Equatable {
  final int? srno;
  final String content;

  const PrivacyPolicy({
    required this.srno,
    required this.content,
  });

  @override
  List<Object?> get props => [srno, content];
}
