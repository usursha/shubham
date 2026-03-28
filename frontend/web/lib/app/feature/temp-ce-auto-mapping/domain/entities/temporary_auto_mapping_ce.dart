import 'package:equatable/equatable.dart';

class TemporaryAutoMappingCE extends Equatable {
  final String ceUserId;
  final String? ceUserName;
  final String city;
  final String employeeCode;
  final String homeAddress;
  final int atmCount;
  final int mappedAtm;
  final int remaining;

  const TemporaryAutoMappingCE({
    required this.ceUserId,
     this.ceUserName,
    required this.city,
    required this.employeeCode,
    required this.homeAddress,
    required this.atmCount,
    required this.mappedAtm,
    required this.remaining,
  });

  // copyWith method implementation
  TemporaryAutoMappingCE copyWith({
    String? ceUserId,
    String? ceUserName,
    String? city,
    String? employeeCode,
    String? homeAddress,
    int? atmCount,
    int? mappedAtm,
    int? remaining,
  }) {
    return TemporaryAutoMappingCE(
      ceUserId: ceUserId ?? this.ceUserId,
      ceUserName: ceUserName ?? this.ceUserName,
      city: city ?? this.city,
      employeeCode: employeeCode ?? this.employeeCode,
      homeAddress: homeAddress ?? this.homeAddress,
      atmCount: atmCount ?? this.atmCount,
      mappedAtm: mappedAtm ?? this.mappedAtm,
      remaining: remaining ?? this.remaining,
    );
  }

  @override
  List<Object?> get props => [
        ceUserId,
        ceUserName,
        city,
        employeeCode,
        homeAddress,
        atmCount,
        mappedAtm,
        remaining,
      ];
}
