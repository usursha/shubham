import 'package:ops360/app/feature/language/domain/entities/atm_tickets_translation.dart';

class ATMTicketsTranslationModel extends ATMTicketsTranslation {
  const ATMTicketsTranslationModel({
    required super.uptimeStatus,
    required super.mtdUptime,
  });

  factory ATMTicketsTranslationModel.fromJson(Map<String, dynamic> json) {
    return ATMTicketsTranslationModel(
      uptimeStatus:
          json['Index-of-ATM-ATM-details-Tickets.Uptime-status'] ?? '',
      mtdUptime: json['Index-of-ATM-ATM-details-Tickets.MTD-Uptime'] ?? '',
    );
  }
}
