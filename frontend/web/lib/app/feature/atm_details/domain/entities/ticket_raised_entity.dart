class TicketRaisedEntity {
  final String atmId;

  TicketRaisedEntity({
    required this.atmId,
  });

  factory TicketRaisedEntity.fromJson(Map<String, dynamic> json) => TicketRaisedEntity(
        atmId: json["atmId"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
      };
}
