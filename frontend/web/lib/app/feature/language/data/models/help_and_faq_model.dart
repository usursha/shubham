import '../../domain/entities/help_and_faq_translation.dart';

class HelpAndFaqModel extends HelpAndFaqTranslation {
  const HelpAndFaqModel({
    required super.psId,
    required super.mtdUptime,
    required super.dateRange,
    required super.atmStatus,
    required super.advanceSearch,
  });

  factory HelpAndFaqModel.fromJson(Map<String, dynamic> json) {
    return HelpAndFaqModel(
      psId: json["Help-and-FAQ.ps-id"],
      mtdUptime: json["Help-and-FAQ.MTDUptime"],
      dateRange: json["Help-and-FAQ.Date-range"],
      atmStatus: json["Help-and-FAQ.ATM-status"],
      advanceSearch: json["Help-and-FAQ.Advance-search"],
    );
  }
}
