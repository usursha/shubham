import 'package:equatable/equatable.dart';

class TemporaryAutoMappingATM extends Equatable {
  final String atmCode;
  final String address;
  final String newCeUserName;
  final int newCeId;
  final String fullName;
  final double distance;
  final String bankName;
  final bool status;
  final String city;

  const TemporaryAutoMappingATM({
    required this.atmCode,
    required this.address,
    required this.newCeUserName,
    required this.fullName,
    required this.distance,
    required this.bankName,
    required this.status,
    required this.city,
    required this.newCeId,
  });

  TemporaryAutoMappingATM copyWith({
    String? atmCode,
    String? address,
    String? newCeUserId,
    String? fullName,
    double? distance,
    String? bankName,
    bool? status,
    String? city,
    int? newCeId,
  }) {
    return TemporaryAutoMappingATM(
      atmCode: atmCode ?? this.atmCode,
      address: address ?? this.address,
      newCeUserName: newCeUserId ?? this.newCeUserName,
      fullName: fullName ?? this.fullName,
      distance: distance ?? this.distance,
      bankName: bankName ?? this.bankName,
      status: status ?? this.status,
      city: city ?? this.city,
      newCeId: newCeId ?? this.newCeId,
    );
  }

  @override
  List<Object?> get props => [
        atmCode,
        address,
        newCeUserName,
        fullName,
        distance,
        bankName,
        status,
        city,
        newCeId,
      ];
}
