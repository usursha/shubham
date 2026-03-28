import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';

class DownTicketsFilter extends Equatable {
  final List<Atmid> atmid;
  final List<Bank> bank;
  final List<Status> status;
  final List<Ticketnumber> ticketnumber;
  final List<Owner> owner;
  final List<Subcalltype?> subcalltype;
  final List<Businessmodel> businessmodel;
  final List<Sitetype?> sitetype;
  final List<Etadatetime?> etadatetime;
  final List<String> sortbyfield;
  final List<Cefullname> cefullname;

  const DownTicketsFilter({
    this.atmid = const [],
    this.bank = const [],
    this.status = const [],
    this.ticketnumber = const [],
    this.owner = const [],
    this.subcalltype = const [],
    this.businessmodel = const [],
    this.sitetype = const [],
    this.etadatetime = const [],
    this.sortbyfield = const [],
    this.cefullname = const [],
  });

  @override
  List<Object?> get props => [
        atmid,
        bank,
        status,
        ticketnumber,
        owner,
        subcalltype,
        businessmodel,
        sitetype,
        etadatetime,
        sortbyfield,
        cefullname,
      ];

  List<DropdownMenuItem<String>> get atmIdDropdown =>
    (atmid.isNotEmpty)
        ? atmid
            .map((e) => DropdownMenuItem<String>(
                  value: e.atmid,
                  child: Text(e.atmid),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get bankDropdown =>
    (bank.isNotEmpty)
        ? bank
            .map((e) => DropdownMenuItem<String>(
                  value: e.bank,
                  child: Text(e.bank),
                ))
            .toList()
        : [];

// Similarly for others:

List<DropdownMenuItem<String>> get statusDropdown =>
    (status.isNotEmpty)
        ? status
            .map((e) => DropdownMenuItem<String>(
                  value: e.status,
                  child: Text(e.status),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get ticketNumberDropdown =>
    (ticketnumber.isNotEmpty)
        ? ticketnumber
            .map((e) => DropdownMenuItem<String>(
                  value: e.ticketnumber,
                  child: Text(e.ticketnumber),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get ownerDropdown =>
    (owner.isNotEmpty)
        ? owner
            .map((e) => DropdownMenuItem<String>(
                  value: e.owner,
                  child: Text(e.owner),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get subCallTypeDropdown =>
    (subcalltype.isNotEmpty)
        ? subcalltype
            .where((e) => e != null)
            .map((e) => DropdownMenuItem<String>(
                  value: e!.subcalltype ?? "-",
                  child: Text(e.subcalltype ?? "-"),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get businessModelDropdown =>
    (businessmodel.isNotEmpty)
        ? businessmodel
            .map((e) => DropdownMenuItem<String>(
                  value: e.businessModel,
                  child: Text(e.businessModel),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get siteTypeDropdown =>
    (sitetype.isNotEmpty)
        ? sitetype
            .where((e) => e != null)
            .map((e) => DropdownMenuItem<String>(
                  value: e!.sitetype ?? "-",
                  child: Text(e.sitetype ?? "-"),
                ))
            .toList()
        : [];

List<DropdownMenuItem<String>> get etaDateTimeDropdown =>
    (etadatetime.isNotEmpty)
        ? etadatetime
            .where((e) => e != null)
            .map((e) => DropdownMenuItem<String>(
                  value: e!.etadatetime ?? "-",
                  child: Text(e.etadatetime ?? "-"),
                ))
            .toList()
        : [];

// List<DropdownMenuItem<String>> get sortByFieldDropdown =>
//     (sortbyfield.isNotEmpty)
//         ? sortbyfield
//             .map((e) => DropdownMenuItem<String>(
//                   value: e,
//                   child: Text(e),
//                 ))
//             .toList()
//         : [];

List<DropdownMenuItem<String>> get ceFullNameDropdown =>
    (cefullname.isNotEmpty)
        ? cefullname
            .map((e) => DropdownMenuItem<String>(
                  value: e.cefullname,
                  child: Text(e.cefullname),
                ))
            .toList()
        : [];

}

// DTO Classes

class Atmid extends Equatable {
  final String atmid;

  const Atmid({required this.atmid});

  @override
  List<Object?> get props => [atmid];
}

class Bank extends Equatable {
  final String bank;

  const Bank({required this.bank});

  @override
  List<Object?> get props => [bank];
}

class Status extends Equatable {
  final String status;

  const Status({required this.status});

  @override
  List<Object?> get props => [status];
}

class Ticketnumber extends Equatable {
  final String ticketnumber;

  const Ticketnumber({required this.ticketnumber});

  @override
  List<Object?> get props => [ticketnumber];
}

class Owner extends Equatable {
  final String owner;

  const Owner({required this.owner});

  @override
  List<Object?> get props => [owner];
}

class Subcalltype extends Equatable {
  final String? subcalltype;

  const Subcalltype({this.subcalltype});

  @override
  List<Object?> get props => [subcalltype];
}

class Businessmodel extends Equatable {
  final String businessModel;

  const Businessmodel({required this.businessModel});

  @override
  List<Object?> get props => [businessModel];
}

class Sitetype extends Equatable {
  final String? sitetype;

  const Sitetype({this.sitetype});

  @override
  List<Object?> get props => [sitetype];
}

class Etadatetime extends Equatable {
  final String? etadatetime;

  const Etadatetime({this.etadatetime});

  @override
  List<Object?> get props => [etadatetime];
}

class Cefullname extends Equatable {
  final String cefullname;

  const Cefullname({required this.cefullname});

  @override
  List<Object?> get props => [cefullname];
}
