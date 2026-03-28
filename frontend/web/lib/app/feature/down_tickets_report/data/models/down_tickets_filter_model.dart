import '../../domain/entities/down_tickets_report_filter.dart';

class DownTicketsFilterModel extends DownTicketsFilter {
  const DownTicketsFilterModel({
    required super.atmid,
    required super.bank,
    required super.status,
    required super.ticketnumber,
    required super.owner,
    required super.subcalltype,
    required super.businessmodel,
    required super.sitetype,
    required super.etadatetime,
    required super.sortbyfield,
    required super.cefullname,
  });

  factory DownTicketsFilterModel.fromJson(Map<String, dynamic> json) {
    return DownTicketsFilterModel(
      atmid: (json['atmid'] as List)
          .map((e) => AtmidModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      bank: (json['bank'] as List)
          .map((e) => BankModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: (json['status'] as List)
          .map((e) => StatusModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ticketnumber: (json['ticketnumber'] as List)
          .map((e) => TicketnumberModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      owner: (json['owner'] as List)
          .map((e) => OwnerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      subcalltype: (json['subcalltype'] as List)
          .map((e) => e == null
              ? null
              : SubcalltypeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      businessmodel: (json['businessmodel'] as List)
          .map((e) => BusinessmodelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      sitetype: (json['sitetype'] as List)
          .map((e) =>
              e == null ? null : SitetypeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      etadatetime: (json['etadatetime'] as List)
          .map((e) =>
              e == null ? null : EtadatetimeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      sortbyfield: List<String>.from(json['sortbyfield'] as List),
      cefullname: (json['cefullname'] as List)
          .map((e) => CefullnameModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'atmid': atmid.map((e) => (e as AtmidModel).toJson()).toList(),
        'bank': bank.map((e) => (e as BankModel).toJson()).toList(),
        'status': status.map((e) => (e as StatusModel).toJson()).toList(),
        'ticketnumber': ticketnumber
            .map((e) => (e as TicketnumberModel).toJson())
            .toList(),
        'owner': owner.map((e) => (e as OwnerModel).toJson()).toList(),
        'subcalltype': subcalltype
            .map((e) => e == null ? null : (e as SubcalltypeModel).toJson())
            .toList(),
        'businessmodel':
            businessmodel.map((e) => (e as BusinessmodelModel).toJson()).toList(),
        'sitetype': sitetype
            .map((e) => e == null ? null : (e as SitetypeModel).toJson())
            .toList(),
        'etadatetime': etadatetime
            .map((e) => e == null ? null : (e as EtadatetimeModel).toJson())
            .toList(),
        'sortbyfield': sortbyfield,
        'cefullname':
            cefullname.map((e) => (e as CefullnameModel).toJson()).toList(),
      };

  DownTicketsFilterModel copyWith({
    List<Atmid>? atmid,
    List<Bank>? bank,
    List<Status>? status,
    List<Ticketnumber>? ticketnumber,
    List<Owner>? owner,
    List<Subcalltype?>? subcalltype,
    List<Businessmodel>? businessmodel,
    List<Sitetype?>? sitetype,
    List<Etadatetime?>? etadatetime,
    List<String>? sortbyfield,
    List<Cefullname>? cefullname,
  }) {
    return DownTicketsFilterModel(
      atmid: atmid ?? this.atmid,
      bank: bank ?? this.bank,
      status: status ?? this.status,
      ticketnumber: ticketnumber ?? this.ticketnumber,
      owner: owner ?? this.owner,
      subcalltype: subcalltype ?? this.subcalltype,
      businessmodel: businessmodel ?? this.businessmodel,
      sitetype: sitetype ?? this.sitetype,
      etadatetime: etadatetime ?? this.etadatetime,
      sortbyfield: sortbyfield ?? this.sortbyfield,
      cefullname: cefullname ?? this.cefullname,
    );
  }
}


class AtmidModel extends Atmid {
  const AtmidModel({required super.atmid});

  factory AtmidModel.fromJson(Map<String, dynamic> json) =>
      AtmidModel(atmid: json['atmid'] as String);

  Map<String, dynamic> toJson() => {'atmid': atmid};

  AtmidModel copyWith({String? atmid}) =>
      AtmidModel(atmid: atmid ?? this.atmid);
}

class BankModel extends Bank {
  const BankModel({required super.bank});

  factory BankModel.fromJson(Map<String, dynamic> json) =>
      BankModel(bank: json['bank'] as String);

  Map<String, dynamic> toJson() => {'bank': bank};

  BankModel copyWith({String? bank}) => BankModel(bank: bank ?? this.bank);
}

class StatusModel extends Status {
  const StatusModel({required super.status});

  factory StatusModel.fromJson(Map<String, dynamic> json) =>
      StatusModel(status: json['status'] as String);

  Map<String, dynamic> toJson() => {'status': status};

  StatusModel copyWith({String? status}) =>
      StatusModel(status: status ?? this.status);
}

class TicketnumberModel extends Ticketnumber {
  const TicketnumberModel({required super.ticketnumber});

  factory TicketnumberModel.fromJson(Map<String, dynamic> json) =>
      TicketnumberModel(ticketnumber: json['ticketnumber'] as String);

  Map<String, dynamic> toJson() => {'ticketnumber': ticketnumber};

  TicketnumberModel copyWith({String? ticketnumber}) =>
      TicketnumberModel(ticketnumber: ticketnumber ?? this.ticketnumber);
}

class OwnerModel extends Owner {
  const OwnerModel({required super.owner});

  factory OwnerModel.fromJson(Map<String, dynamic> json) =>
      OwnerModel(owner: json['owner'] as String);

  Map<String, dynamic> toJson() => {'owner': owner};

  OwnerModel copyWith({String? owner}) => OwnerModel(owner: owner ?? this.owner);
}

class SubcalltypeModel extends Subcalltype {
  const SubcalltypeModel({super.subcalltype});

  factory SubcalltypeModel.fromJson(Map<String, dynamic> json) =>
      SubcalltypeModel(subcalltype: json['subcalltype'] as String?);

  Map<String, dynamic> toJson() => {'subcalltype': subcalltype};

  SubcalltypeModel copyWith({String? subcalltype}) =>
      SubcalltypeModel(subcalltype: subcalltype ?? this.subcalltype);
}

class BusinessmodelModel extends Businessmodel {
  const BusinessmodelModel({required super.businessModel});

  factory BusinessmodelModel.fromJson(Map<String, dynamic> json) =>
      BusinessmodelModel(businessModel: json['businessModel'] as String);

  Map<String, dynamic> toJson() => {'businessModel': businessModel};

  BusinessmodelModel copyWith({String? businessModel}) =>
      BusinessmodelModel(businessModel: businessModel ?? this.businessModel);
}

class SitetypeModel extends Sitetype {
  const SitetypeModel({super.sitetype});

  factory SitetypeModel.fromJson(Map<String, dynamic> json) =>
      SitetypeModel(sitetype: json['sitetype'] as String?);

  Map<String, dynamic> toJson() => {'sitetype': sitetype};

  SitetypeModel copyWith({String? sitetype}) =>
      SitetypeModel(sitetype: sitetype ?? this.sitetype);
}

class EtadatetimeModel extends Etadatetime {
  const EtadatetimeModel({super.etadatetime});

  factory EtadatetimeModel.fromJson(Map<String, dynamic> json) =>
      EtadatetimeModel(etadatetime: json['etadatetime'] as String?);

  Map<String, dynamic> toJson() => {'etadatetime': etadatetime};

  EtadatetimeModel copyWith({String? etadatetime}) =>
      EtadatetimeModel(etadatetime: etadatetime ?? this.etadatetime);
}

class CefullnameModel extends Cefullname {
  const CefullnameModel({required super.cefullname});

  factory CefullnameModel.fromJson(Map<String, dynamic> json) =>
      CefullnameModel(cefullname: json['cefullname'] as String);

  Map<String, dynamic> toJson() => {'cefullname': cefullname};

  CefullnameModel copyWith({String? cefullname}) =>
      CefullnameModel(cefullname: cefullname ?? this.cefullname);
}

