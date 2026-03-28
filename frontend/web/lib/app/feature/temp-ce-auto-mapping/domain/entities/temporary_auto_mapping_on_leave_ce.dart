import 'package:equatable/equatable.dart';

class TemporaryAutoMappingOnLeaveCE extends Equatable {
  final int userId;
  final String userName;
  final int leaveId;
  final String startRange;
  final String endRange;
  final String fullName;
  final String emailId;
  final String address;
  final int mappedAtm;
  final int totalAtms;
  final String percentageMapped;
  final String? profilePic;

  const TemporaryAutoMappingOnLeaveCE({
    required this.userId,
    required this.userName,
    required this.leaveId,
    required this.startRange,
    required this.endRange,
    required this.fullName,
    required this.emailId,
    required this.address,
    required this.mappedAtm,
    required this.totalAtms,
    required this.percentageMapped,
    this.profilePic,
  });

  // copyWith method implementation
  TemporaryAutoMappingOnLeaveCE copyWith({
    int? userId,
    String? userName,
    int? leaveId,
    String? startRange,
    String? endRange,
    String? fullName,
    String? emailId,
    String? address,
    int? mappedAtm,
    int? totalAtms,
    String? percentageMapped,
    String? profilePic,
  }) {
    return TemporaryAutoMappingOnLeaveCE(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      leaveId: leaveId ?? this.leaveId,
      startRange: startRange ?? this.startRange,
      endRange: endRange ?? this.endRange,
      fullName: fullName ?? this.fullName,
      emailId: emailId ?? this.emailId,
      address: address ?? this.address,
      mappedAtm: mappedAtm ?? this.mappedAtm,
      totalAtms: totalAtms ?? this.totalAtms,
      percentageMapped: percentageMapped ?? this.percentageMapped,
      profilePic: profilePic ?? this.profilePic,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        userName,
        leaveId,
        startRange,
        endRange,
        fullName,
        emailId,
        address,
        mappedAtm,
        totalAtms,
        percentageMapped,
        profilePic,
      ];

  // Helper getter for numeric percentage
  double get percentage {
    if (totalAtms == 0) return 0.0;
    return mappedAtm / totalAtms;
  }

  // Helper getter for numeric percentage from string
  double get numericPercentage {
    final numericValue = percentageMapped.replaceAll('%', '').trim();
    return double.tryParse(numericValue) ?? 0.0;
  }
}
