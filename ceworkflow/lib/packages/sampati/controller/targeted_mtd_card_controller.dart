import 'dart:convert';

import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/extension/dictinct_extension.dart';
import 'package:ceworkflow/app/models/dashboard_models/assign_atm_filter_response_model.dart';
import 'package:ceworkflow/packages/sampati/controller/token_sampati_controller.dart';
import 'package:ceworkflow/packages/sampati/data/models/dashboard_sampati_model.dart';
import 'package:ceworkflow/packages/sampati/data/models/last_updated_date_model.dart';
import 'package:ceworkflow/packages/sampati/data/models/target_mtd_assigned_atm_sampati_model.dart';
import 'package:ceworkflow/packages/sampati/data/repository/atm_filter_repo.dart';
import 'package:ceworkflow/packages/sampati/data/repository/auth_repo/sampati_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class TargetedMtdCardSampatiController extends ChangeNotifier {
  final _myRepo = SampatiRepo();
  final _atmFilterRepo = AtmFilterRepo();

  Ref ref;

  TargetedMtdCardSampatiController(this.ref);

  DashboardSampatiResponse? dashboardSampatiResponse = null;

  bool isSampattiDataLoad = true;

  LastUpdatedBankDataResponse? lastUpdatedBankDataResponse = null;

  String lastUpdatedBankDate = "";

  int selectedTab = 0;

  final TextEditingController searchController = TextEditingController();

  TargetMtdAssignedAtmSampatiResponse? targetMtdAssignedAtmSampatiResponse = null;

  List<SampattiData> allAtmList = [];
  List<SampattiData> allAtmAllList = [];
  List<SampattiData> uptimeList = [];
  List<SampattiData> uptimeAllList = [];
  List<SampattiData> transactionList = [];
  List<SampattiData> transactionAllList = [];

  bool isAllAtmLoading = true;
  bool isTransactionAtmLoading = true;
  bool isUptimeAtmLoading = true;

  int selectedSortFilter = -1;
  List<String> selectedGradeFilter = [];
  TrendFilter? selectedTransactionTrendFilter;
  TrendFilter? selectedUptimeTrendFilter;
  List<String> selectedBankFilter = [];
  List<String> selectedLocationFilter = [];

  AssignAtmFilterResponseModel? assignAtmFilterResponseModel;
  List<GradeFilter> gradeFilter = [];
  List<TrendFilter> transactionTrendFilter = [];
  List<BankFilter> bankFilters = [];
  List<LocationFilter> locationFilters = [];
  List<TrendFilter> uptimetrendFilter = [];

  List<String> allSortFilter = [
    'Grade : High to low',
    'Grade : Low to high',
    'Transaction : High to low',
    'Transaction : Low to high',
    'Uptime : High to low',
    'Uptime : Low to high',
    'Down Time : High to low',
    'Down Time : Low to high',
  ];





  //======================  Uptime atm details =======================================

  TargetMtdAssignedAtmSampatiResponse?
  targetMtdAssignedAtmUptimeSampatiResponse = null;


  int selectedIndexUptimeSortFilter = -1;
  List<int> selectedIndexUptimeGradeFilter = [];
  List<String> selectedIndexUptimeGradeString = [];

  TrendFilter? selectedIndexUptimeTransactionTrendFilter;
  TrendFilter? selectedIndexUptimeUptimeTrendFilter;
  List<int> selectedIndexUptimeBankFilter = [];
  List<String> selectedIndexUptimeBankString = [];

  List<int> selectedIndexUptimeLocationFilter = [];
  List<String> selectedIndexUptimeLocationString = [];

  List<String> uptimeSortFilter = [
    'Grade : High to low',
    'Grade : Low to high',
    'Transaction : High to low',
    'Transaction : Low to high',
    'Uptime : High to low',
    'Uptime : Low to high',
    'Down Time : High to low',
    'Down Time : Low to high',
  ];

  List<GradeFilter> uptimeGradeFilter = [];
  List<BankFilter> uptimebankNameFilter = [];
  List<LocationFilter> uptimeLocationFilter = [];
  List<TrendFilter> uptimeTransactionTrendFilter = [];
  List<TrendFilter> uptimeUptimeTrendFliter = [];

  // List<String> uptimeGradeFilter = [];
  // List<String> uptimebankNameFilter = [];
  // List<String> uptimeLocationFilter = [];
  // List<String> uptimeTransactionTrendFilter = [];
  // List<String> uptimeUptimeTrendFliter = [];


  // List<String> allGradeFilter = [];
  // List<String> allbankNameFilter = [];
  // List<String> allLocationFilter = [];
  // List<String> allTransactionTrendFilter = [
  //   'Less Than -100%',
  //   '-(100% - 80%)',
  //   '-(80% - 60%)',
  //   '-(60% - 40%)',
  //   '-(40% - 20%)',
  //   '-(20% - 0%)',
  //   '+(100% - 80%)',
  //   '+(80% - 60%)',
  //   '+(60% - 40%)',
  //   '+(40% - 20%)',
  //   '+(20% - 0%)',
  //   'More Than +100%'
  // ];
  // List<String> allUptimeTrendFliter = [
  //   'Less Than -100%',
  //   '-(100% - 80%)',
  //   '-(80% - 60%)',
  //   '-(60% - 40%)',
  //   '-(40% - 20%)',
  //   '-(20% - 0%)',
  //   '+(100% - 80%)',
  //   '+(80% - 60%)',
  //   '+(60% - 40%)',
  //   '+(40% - 20%)',
  //   '+(20% - 0%)',
  //   'More Than +100%'
  // ];



  //======================  Transaction atm details =======================================

  TargetMtdAssignedAtmSampatiResponse?
  targetMtdAssignedAtmTransactionSampatiResponse = null;


  int selectedIndexTransactionSortFilter = -1;
  List<int> selectedIndexTransactionGradeFilter = [];
  List<String> selectedIndexTransactionGradeString = [];

  TrendFilter? selectedIndexTransactionTransactionTrendFilter;
  TrendFilter? selectedIndexTransactionUptimeTrendFilter;

  List<int> selectedIndexTransactionBankFilter = [];
  List<String> selectedIndexTransactionBankString = [];

  List<int> selectedIndexTransactionLocationFilter = [];
  List<String> selectedIndexTransactionLocationString = [];

  List<String> transactionSortFilter = [
    'Grade : High to low',
    'Grade : Low to high',
    'Transaction : High to low',
    'Transaction : Low to high',
    'Uptime : High to low',
    'Uptime : Low to high',
    'Down Time : High to low',
    'Down Time : Low to high',
  ];
  List<GradeFilter> transactionGradeFilter = [];
  List<BankFilter> transactionbankNameFilter = [];
  List<LocationFilter> transactionLocationFilter = [];
  List<TrendFilter> transactionTransactionTrendFilter = [];
  List<TrendFilter> transactionUptimeTrendFliter = [];


  clearAllData()
  {
    dashboardSampatiResponse = null;

    isSampattiDataLoad = true;

    lastUpdatedBankDataResponse = null;

    lastUpdatedBankDate = "";

    selectedTab = 0;
    targetMtdAssignedAtmSampatiResponse = null;

    allAtmList = [];
    allAtmAllList = [];
    uptimeList = [];
    uptimeAllList = [];
    transactionList = [];
    transactionAllList = [];

    isAllAtmLoading = true;
    isTransactionAtmLoading = true;
    isUptimeAtmLoading = true;

    selectedSortFilter = -1;
    selectedGradeFilter = [];
    selectedTransactionTrendFilter = null;
    selectedUptimeTrendFilter = null;
    selectedBankFilter = [];
    selectedLocationFilter = [];

    assignAtmFilterResponseModel = null;
    gradeFilter = [];
    transactionTrendFilter = [];
    bankFilters = [];
    locationFilters = [];
    uptimetrendFilter = [];

    allSortFilter = [
      'Grade : High to low',
      'Grade : Low to high',
      'Transaction : High to low',
      'Transaction : Low to high',
      'Uptime : High to low',
      'Uptime : Low to high',
      'Down Time : High to low',
      'Down Time : Low to high',
    ];

    targetMtdAssignedAtmUptimeSampatiResponse = null;

    selectedIndexUptimeSortFilter = -1;
    selectedIndexUptimeGradeFilter = [];
    selectedIndexUptimeGradeString = [];

    selectedIndexUptimeTransactionTrendFilter;
    selectedIndexUptimeUptimeTrendFilter;
    selectedIndexUptimeBankFilter = [];
    selectedIndexUptimeBankString = [];

    selectedIndexUptimeLocationFilter = [];
    selectedIndexUptimeLocationString = [];

    uptimeSortFilter = [
      'Grade : High to low',
      'Grade : Low to high',
      'Transaction : High to low',
      'Transaction : Low to high',
      'Uptime : High to low',
      'Uptime : Low to high',
      'Down Time : High to low',
      'Down Time : Low to high',
    ];

    uptimeGradeFilter = [];
    uptimebankNameFilter = [];
    uptimeLocationFilter = [];
    uptimeTransactionTrendFilter = [];
    uptimeUptimeTrendFliter = [];
    targetMtdAssignedAtmTransactionSampatiResponse = null;

    selectedIndexTransactionSortFilter = -1;
    selectedIndexTransactionGradeFilter = [];
    selectedIndexTransactionGradeString = [];

    selectedIndexTransactionTransactionTrendFilter = null;
    selectedIndexTransactionUptimeTrendFilter = null;

    selectedIndexTransactionBankFilter = [];
    selectedIndexTransactionBankString = [];

    selectedIndexTransactionLocationFilter = [];
    selectedIndexTransactionLocationString = [];

    transactionSortFilter = [
      'Grade : High to low',
      'Grade : Low to high',
      'Transaction : High to low',
      'Transaction : Low to high',
      'Uptime : High to low',
      'Uptime : Low to high',
      'Down Time : High to low',
      'Down Time : Low to high',
    ];
    transactionGradeFilter = [];
    transactionbankNameFilter = [];
    transactionLocationFilter = [];
    transactionTransactionTrendFilter = [];
    transactionUptimeTrendFliter = [];

    notifyListeners();
  }


  Future<Map<String, dynamic>?> getSampatiDashboard(String userName) async {
    debugPrint("sampatti called");
    isSampattiDataLoad = true;
    notifyListeners();
    try {
      final response = await _myRepo.getSampatiDashboardData(userName);
      debugPrint("sampatti dashboard response data${response}");
      if (response.keys.first == 'true') {

        dashboardSampatiResponse = dashboardSampatiResponseFromJson(response.values.first);

        if (dashboardSampatiResponse!.responseDescription!
            .toLowerCase()
            .contains('Invalid Token'.toLowerCase())) {
          String? name = await SharedPrefUtils.getString('username');
          debugPrint("1111111111111111111111112");
          await ref.read(tokenSampatiController).fetchLoginData(name ?? '');
          debugPrint("1111111111111111111111113");
          await getSampatiDashboard(name ?? ''); // kundan.kumar
          debugPrint("1111111111111111111111114");

          await getSampatiLastModifiedDate(name ?? '');
        }

        await getSampatiLastModifiedDate(userName ?? '');

        isSampattiDataLoad = false;
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'getSampatiDashboard catch error $e');
    }
    notifyListeners();
  }

  //===================== get sampati last modified date
  Future<Map<String, dynamic>?> getSampatiLastModifiedDate(String userName) async {
    try {
      final response = await _myRepo.getSampatiLastModifiedDateData(userName);

      if (response.keys.first == 'true') {

        lastUpdatedBankDataResponse =
            lastUpdatedBankDataResponseFromJson(response.values.first);

        if (lastUpdatedBankDataResponse != null) {
          if (lastUpdatedBankDataResponse?.data?.length != 0) {
            lastUpdatedBankDate =
                lastUpdatedBankDataResponse?.data?.first.date.toString() ?? "";
            //  await formatDate1(
            //     lastUpdatedBankDataResponse?.data?.first.date.toString() ?? "");
            notifyListeners();
          }
        }

        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'getSampatiLastModifiedDate catch error $e');
    }
    notifyListeners();
  }

  String formatDate1(String dateString) {
    if (dateString.isNotEmpty) {
      // Create a DateFormat object to parse the input date
      DateFormat inputFormat = DateFormat('MMM d, yyyy');

      // Parse the input date to a DateTime object
      DateTime date = inputFormat.parse(dateString);

      // Create a DateFormat object for the desired output format
      DateFormat outputFormat = DateFormat('dd/MM/yyyy');

      // Format the DateTime object to the desired format
      return outputFormat.format(date);
      // return formatter.format(dateTime);
    }

    return "";
  }
  //======================  All atm details =======================================



  void allClearFilter({required SampattiFilterTypeEnum filterType}) {
    selectedSortFilter = -1;
    selectedGradeFilter = [];
    selectedTransactionTrendFilter = null;
    selectedUptimeTrendFilter = null;
    selectedBankFilter = [];
    selectedLocationFilter = [];
    if(filterType == SampattiFilterTypeEnum.all)
    {
      allAtmList = allAtmAllList;

    }else if(filterType == SampattiFilterTypeEnum.uptime)
    {
      uptimeList = uptimeAllList;

    }else if(filterType == SampattiFilterTypeEnum.transaction)
    {
      transactionList = transactionAllList;
    }
    notifyListeners();
  }


  Future<List<SampattiData>> applySampattiFilter({required List<SampattiData> filterData, required List<SampattiData> givenData}) async {


    filterData = [];
    if(selectedSortFilter == -1 && selectedGradeFilter.isEmpty && selectedTransactionTrendFilter == null && selectedUptimeTrendFilter == null && selectedBankFilter.isEmpty && selectedLocationFilter.isEmpty)
    {
      filterData = givenData;
      return filterData;
    }

    if (selectedGradeFilter.length != 0) {
      List<SampattiData> result = await getGradeList(givenData: givenData,searchTerms: selectedGradeFilter);
      filterData.addAll(result);

      result = [];
    }

    //=== add uptime transaction =======

    if (selectedTransactionTrendFilter != null) {

      List<SampattiData> result = await transactionTrendFilterValues(givenData: givenData,min: selectedTransactionTrendFilter!.min, max: selectedTransactionTrendFilter!.max);

      filterData.addAll(result);
      result = [];
    }

    if (selectedUptimeTrendFilter != null) {
      List<SampattiData> result = await UptimeTrendFilterValues( givenData: givenData,min: selectedUptimeTrendFilter!.min, max: selectedUptimeTrendFilter!.max);

      filterData.addAll(result);

      result = [];
    }

    if (selectedBankFilter.length != 0) {
      List<SampattiData> result = await getBankList(givenData: givenData,searchTerms: selectedBankFilter);

      filterData.addAll(result);

      result = [];
    }

    if (selectedLocationFilter.length != 0) {
      List<SampattiData> result = await getLocationList(givenData: givenData,searchTerms: selectedLocationFilter);

      filterData.addAll(result);

      result = [];
    }


    if (selectedSortFilter != -1) {

      if(filterData.isEmpty)
      {
        filterData = givenData;
      }


      filterData = await allSortFunction(givenData: filterData);
    }

    var distinctList = filterData.distinctBy((x) => x.atmId!).toList();
    filterData = distinctList;
    return filterData;
  }


  // allShowResultFliter() async {
  //
  //   targetMtdAssignedAtmResponse!.clear();
  //
  //   // targetMtdAssignedAtmResponse!.addAll(targetMtdAssignedAtmFinal);
  //
  //
  //   if (selectedSortFilter != -1) {
  //
  //     allSortFunction();
  //   }
  //
  //   if (selectedGradeFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getGradeList(selectedGradeFilter);
  //     // targetMtdAssignedAtmResponse?.clear();
  //
  //     targetMtdAssignedAtmResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   //=== add uptime transaction =======
  //
  //   if (selectedTransactionTrendFilter != null) {
  //     List<Datum> result = [];
  //
  //     result = await transactionTrendFilterValues(min: selectedTransactionTrendFilter!.min, max: selectedTransactionTrendFilter!.max);
  //     // return result;
  //     // if (selectedIndexallTransactionTrendFilter == 0) {
  //     //   result = await allTranscationFunction(100, 0, 'm');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 1) {
  //     //   result = await allTranscationFunction(-100, -80, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 2) {
  //     //   result = await allTranscationFunction(-80, -60, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 3) {
  //     //   result = await allTranscationFunction(-60, -40, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 4) {
  //     //   result = await allTranscationFunction(-40, -20, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 5) {
  //     //   result = await allTranscationFunction(-20, -0, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 6) {
  //     //   result = await allTranscationFunction(80, 100, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 7) {
  //     //   result = await allTranscationFunction(60, 80, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 8) {
  //     //   result = await allTranscationFunction(40, 60, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 9) {
  //     //   result = await allTranscationFunction(20, 40, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 10) {
  //     //   result = await allTranscationFunction(0, 20, 'in');
  //     // }
  //     // if (selectedIndexallTransactionTrendFilter == 11) {
  //     //   result = await allTranscationFunction(100, 0, 'p');
  //     // }
  //
  //     // targetMtdAssignedAtmResponse?.clear();
  //
  //     targetMtdAssignedAtmResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedUptimeTrendFilter != null) {
  //     List<Datum> result = [];
  //
  //     result = await UptimeTrendFilterValues(min: selectedUptimeTrendFilter!.min, max: selectedUptimeTrendFilter!.max);
  //     // if (selectedIndexallUptimeTrendFilter == 0) {
  //     //   result = await allUptimeFunction(100, 0, 'm');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 1) {
  //     //   result = await allUptimeFunction(-100, -80, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 2) {
  //     //   result = await allUptimeFunction(-80, -60, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 3) {
  //     //   result = await allUptimeFunction(-60, -40, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 4) {
  //     //   result = await allUptimeFunction(-40, -20, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 5) {
  //     //   result = await allUptimeFunction(-20, -0, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 6) {
  //     //   result = await allUptimeFunction(80, 100, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 7) {
  //     //   result = await allUptimeFunction(60, 80, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 8) {
  //     //   result = await allUptimeFunction(40, 60, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 9) {
  //     //   result = await allUptimeFunction(20, 40, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 10) {
  //     //   result = await allUptimeFunction(0, 20, 'in');
  //     // }
  //     // if (selectedIndexallUptimeTrendFilter == 11) {
  //     //   result = await allUptimeFunction(100, 0, 'p');
  //     // }
  //
  //     // targetMtdAssignedAtmResponse?.clear();
  //
  //     targetMtdAssignedAtmResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedBankFilter.length != 0) {
  //     List<Datum> result;
  //     result = await getBankList(selectedBankFilter);
  //
  //     // targetMtdAssignedAtmResponse?.clear();
  //
  //     targetMtdAssignedAtmResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedLocationFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getLocationList(selectedLocationFilter);
  //
  //     // targetMtdAssignedAtmResponse?.clear();
  //
  //     targetMtdAssignedAtmResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   var distinctList = targetMtdAssignedAtmResponse!.distinctBy((x) => x.atmId!).toList();
  //   targetMtdAssignedAtmResponse = distinctList;
  //   notifyListeners();
  // }

  List<SampattiData> allSortFunction({required List<SampattiData> givenData}) {
    if (selectedSortFilter == 0) {
      givenData.sort((a, b) => b.grade!.compareTo(a.grade!));
    }

    if (selectedSortFilter == 1) {
      givenData.sort((a, b) => a.grade!.compareTo(b.grade!));
    }

    if (selectedSortFilter == 2) {
      givenData.sort((a, b) => b.transactionTrend!.compareTo(a.transactionTrend!));
    }

    if (selectedSortFilter == 3) {
      givenData.sort((a, b) => a.transactionTrend!.compareTo(b.transactionTrend!));
    }

    if (selectedSortFilter == 4) {
      givenData.sort((a, b) => b.uptimeTrend!.compareTo(a.uptimeTrend!));
    }

    if (selectedSortFilter == 5) {
      givenData.sort((a, b) => a.uptimeTrend!.compareTo(b.uptimeTrend!));
    }

    return givenData;
  }

  List<SampattiData> allTranscationFunction(min, max, type) {
    if (type == 'in') {
      return allAtmList!
          .where((value) =>
              value.transactionTrend! >= min && value.transactionTrend! <= max)
          .toList();
    }
    if (type == 'p') {
      return allAtmList!
          .where((value) => value.transactionTrend! >= min)
          .toList();
    }
    if (type == 'm') {
      return allAtmList!
          .where((value) => value.transactionTrend! <= min)
          .toList();
    }
    return [];
  }

  List<SampattiData> transactionTrendFilterValues({required List<SampattiData> givenData,required int min,required int max}) {
      return givenData.where((value) =>
      value.transactionTrend! >= min && value.transactionTrend! <= max)
          .toList();
  }

  List<SampattiData> UptimeTrendFilterValues({required List<SampattiData> givenData,required int min,required int max}) {
    return givenData!
        .where((value) =>
    value.uptimeTrend! >= min && value.uptimeTrend! <= max)
        .toList();
  }

  List<SampattiData> allUptimeFunction({required List<SampattiData> givenData, required int min,required int max,required String type}) {
    if (type == 'in') {
      return givenData.where((value) => value.uptimeTrend! >= min && value.uptimeTrend! <= max).toList();
    }
    if (type == 'p') {
      return givenData.where((value) => value.uptimeTrend! >= min).toList();
    }
    if (type == 'm') {
      return givenData.where((value) => value.uptimeTrend! <= min).toList();
    }
    return [];
  }

  List<SampattiData> getGradeList({required List<SampattiData> givenData, required List<String> searchTerms}) {
    return givenData.where((e) {
      return searchTerms.any((term) => e.grade!.contains(term));
    }).toList();
  }

  List<SampattiData> getBankList({required List<SampattiData> givenData, required List<String> searchTerms}) {
    return givenData.where((e) {
      return searchTerms.any((term) => e.bankName!.contains(term));
    }).toList();
  }

  List<SampattiData> getLocationList({required List<SampattiData> givenData, required List<String> searchTerms}) {
    return givenData.where((e) {
      return searchTerms.any((term) => e.location!.contains(term));
    }).toList();
  }

  Future<int?> getTargetMtdAssignedAtm(userName) async {
    try {
      isAllAtmLoading = true;
      isUptimeAtmLoading = true;
      isTransactionAtmLoading = true;
      notifyListeners();
      final response = await _myRepo.getTargetMtdAssignedAtmData(userName);

      if (response.keys.first == 'true') {

        targetMtdAssignedAtmSampatiResponse = targetMtdAssignedAtmSampatiResponseFromJson(response.values.first);

        allAtmList = targetMtdAssignedAtmSampatiResponse!.data!;

        allAtmList.sort((a,b) => a.atmId!.compareTo(b.atmId!));

        allAtmAllList = allAtmList;

        transactionList = allAtmList;

        transactionAllList = allAtmList;

        uptimeList = allAtmList;

        uptimeAllList = allAtmList;

        isUptimeAtmLoading = false;

        isTransactionAtmLoading = false;

        isAllAtmLoading = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtm catch error $e");
    }
  }

  Future<int?> getTargetMtdAssignedAtmFilter({required WidgetRef ref}) async {
    try {
      final response = await _atmFilterRepo.getTargetMtdAssignedAtmFilterData(ref: ref);

      if (response.keys.first == 'true') {

        assignAtmFilterResponseModel = assignAtmFilterResponseModelFromJson(jsonEncode(response.values.first));

        gradeFilter = assignAtmFilterResponseModel!.gradeFilter;
        transactionTrendFilter = assignAtmFilterResponseModel!.transactionTrendFilter;
        bankFilters = assignAtmFilterResponseModel!.bankFilters;
        locationFilters = assignAtmFilterResponseModel!.locationFilters;
        uptimetrendFilter = assignAtmFilterResponseModel!.uptimetrendFilter;

        uptimeGradeFilter = assignAtmFilterResponseModel!.gradeFilter;
        uptimeTransactionTrendFilter = assignAtmFilterResponseModel!.transactionTrendFilter;
        uptimebankNameFilter = assignAtmFilterResponseModel!.bankFilters;
        uptimeLocationFilter = assignAtmFilterResponseModel!.locationFilters;
        uptimeUptimeTrendFliter = assignAtmFilterResponseModel!.uptimetrendFilter;


        transactionGradeFilter = assignAtmFilterResponseModel!.gradeFilter;
        transactionTransactionTrendFilter = assignAtmFilterResponseModel!.transactionTrendFilter;
        transactionbankNameFilter = assignAtmFilterResponseModel!.bankFilters;
        transactionLocationFilter = assignAtmFilterResponseModel!.locationFilters;
        transactionUptimeTrendFliter = assignAtmFilterResponseModel!.uptimetrendFilter;

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtm catch error $e");
    }
  }

  void uptimeClearFilter() {
    selectedIndexUptimeSortFilter = -1;
    selectedIndexUptimeGradeFilter = [];
    selectedIndexUptimeGradeString = [];

    selectedIndexUptimeTransactionTrendFilter = null;
    selectedIndexUptimeUptimeTrendFilter = null;
    selectedIndexUptimeBankFilter = [];
    selectedIndexUptimeBankString = [];

    selectedIndexUptimeLocationFilter = [];
    selectedIndexUptimeLocationString = [];

    uptimeList?.clear();
    uptimeList?.addAll(uptimeAllList);

    notifyListeners();
  }
  //
  // uptimeShowResultFliter() async {
  //
  //   targetMtdAssignedAtmUptimeResponse!.clear();
  //
  //   targetMtdAssignedAtmUptimeResponse!.addAll(targetMtdAssignedAtmUptimeFinal);
  //
  //
  //   if (selectedIndexUptimeSortFilter != -1) {
  //
  //     uptimeSortFunction();
  //   }
  //
  //   if (selectedIndexUptimeGradeFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getUptimeGradeList(selectedIndexUptimeGradeString);
  //
  //     targetMtdAssignedAtmUptimeResponse?.clear();
  //
  //     targetMtdAssignedAtmUptimeResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   //=== add uptime transaction =======
  //
  //   if (selectedIndexUptimeTransactionTrendFilter != null) {
  //     List<Datum> result = [];
  //     result = await transactionTrendFilterValues(min: selectedIndexUptimeTransactionTrendFilter!.min, max: selectedIndexUptimeTransactionTrendFilter!.min);
  //
  //     // if (selectedIndexUptimeTransactionTrendFilter == 0) {
  //     //   result = await uptimeTranscationFunction(100, 0, 'm');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 1) {
  //     //   result = await uptimeTranscationFunction(-100, -80, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 2) {
  //     //   result = await uptimeTranscationFunction(-80, -60, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 3) {
  //     //   result = await uptimeTranscationFunction(-60, -40, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 4) {
  //     //   result = await uptimeTranscationFunction(-40, -20, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 5) {
  //     //   result = await uptimeTranscationFunction(-20, -0, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 6) {
  //     //   result = await uptimeTranscationFunction(80, 100, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 7) {
  //     //   result = await uptimeTranscationFunction(60, 80, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 8) {
  //     //   result = await uptimeTranscationFunction(40, 60, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 9) {
  //     //   result = await uptimeTranscationFunction(20, 40, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 10) {
  //     //   result = await uptimeTranscationFunction(0, 20, 'in');
  //     // }
  //     // if (selectedIndexUptimeTransactionTrendFilter == 11) {
  //     //   result = await uptimeTranscationFunction(100, 0, 'p');
  //     // }
  //
  //     targetMtdAssignedAtmUptimeResponse?.clear();
  //
  //     targetMtdAssignedAtmUptimeResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedIndexUptimeUptimeTrendFilter != -1) {
  //     List<Datum> result = [];
  //
  //     result = await UptimeTrendFilterValues(min: selectedIndexUptimeUptimeTrendFilter!.min, max: selectedIndexUptimeUptimeTrendFilter!.max);
  //
  //     // if (selectedIndexUptimeUptimeTrendFilter == 0) {
  //     //   result = await uptimeUptimeFunction(100, 0, 'm');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 1) {
  //     //   result = await uptimeUptimeFunction(-100, -80, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 2) {
  //     //   result = await uptimeUptimeFunction(-80, -60, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 3) {
  //     //   result = await uptimeUptimeFunction(-60, -40, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 4) {
  //     //   result = await uptimeUptimeFunction(-40, -20, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 5) {
  //     //   result = await uptimeUptimeFunction(-20, -0, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 6) {
  //     //   result = await uptimeUptimeFunction(80, 100, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 7) {
  //     //   result = await uptimeUptimeFunction(60, 80, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 8) {
  //     //   result = await uptimeUptimeFunction(40, 60, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 9) {
  //     //   result = await uptimeUptimeFunction(20, 40, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 10) {
  //     //   result = await uptimeUptimeFunction(0, 20, 'in');
  //     // }
  //     // if (selectedIndexUptimeUptimeTrendFilter == 11) {
  //     //   result = await uptimeUptimeFunction(100, 0, 'p');
  //     // }
  //
  //     targetMtdAssignedAtmUptimeResponse?.clear();
  //
  //     targetMtdAssignedAtmUptimeResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedIndexUptimeBankFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getUptimeBankList(selectedIndexUptimeBankString);
  //
  //     targetMtdAssignedAtmUptimeResponse?.clear();
  //
  //     targetMtdAssignedAtmUptimeResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedIndexUptimeLocationFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getUptimeLocationList(selectedIndexUptimeLocationString);
  //
  //     targetMtdAssignedAtmUptimeResponse?.clear();
  //
  //     targetMtdAssignedAtmUptimeResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //
  //   notifyListeners();
  // }

  uptimeSortFunction() {
    if (selectedIndexUptimeSortFilter == 0) {
      uptimeList!
          .sort((a, b) => b.grade!.compareTo(a.grade!));
    }

    if (selectedIndexUptimeSortFilter == 1) {
      uptimeList!
          .sort((a, b) => a.grade!.compareTo(b.grade!));
    }

    if (selectedIndexUptimeSortFilter == 2) {
      uptimeList!
          .sort((a, b) => b.transactionTrend!.compareTo(a.transactionTrend!));
    }

    if (selectedIndexUptimeSortFilter == 3) {
      uptimeList!
          .sort((a, b) => a.transactionTrend!.compareTo(b.transactionTrend!));
    }

    if (selectedIndexUptimeSortFilter == 4) {
      uptimeList!
          .sort((a, b) => b.uptimeTrend!.compareTo(a.uptimeTrend!));
    }

    if (selectedIndexUptimeSortFilter == 5) {
      uptimeList!
          .sort((a, b) => a.uptimeTrend!.compareTo(b.uptimeTrend!));
    }
  }

  List<SampattiData> uptimeTranscationFunction(min, max, type) {
    if (type == 'in') {
      return uptimeList
          .where((value) =>
              value.transactionTrend! >= min && value.transactionTrend! <= max)
          .toList();
    }
    if (type == 'p') {
      return uptimeList
          .where((value) => value.transactionTrend! >= min)
          .toList();
    }
    if (type == 'm') {
      return uptimeList
          .where((value) => value.transactionTrend! <= min)
          .toList();
    }
    return [];
  }

  List<SampattiData> uptimeUptimeFunction(min, max, type) {
    if (type == 'in') {
      return uptimeList
          .where(
              (value) => value.uptimeTrend! >= min && value.uptimeTrend! <= max)
          .toList();
    }
    if (type == 'p') {
      return uptimeList
          .where((value) => value.uptimeTrend! >= min)
          .toList();
    }
    if (type == 'm') {
      return uptimeList
          .where((value) => value.uptimeTrend! <= min)
          .toList();
    }
    return [];
  }

  List<SampattiData> getUptimeGradeList(List<String> searchTerms) {
    return uptimeList.where((e) {
      return searchTerms.any((term) => e.grade!.contains(term));
    }).toList();
  }

  List<SampattiData> getUptimeBankList(List<String> searchTerms) {
    return uptimeList.where((e) {
      return searchTerms.any((term) => e.bankName!.contains(term));
    }).toList();
  }

  List<SampattiData> getUptimeLocationList(List<String> searchTerms) {
    return uptimeList.where((e) {
      return searchTerms.any((term) => e.location!.contains(term));
    }).toList();
  }

  Future<int?> getTargetMtdAssignedAtmUptime(userName) async {
    try {
      isUptimeAtmLoading = true;
      notifyListeners();

      final response = await _myRepo.getTargetMtdAssignedAtmUptimeData(userName);

      if (response.keys.first == 'true') {

        targetMtdAssignedAtmUptimeSampatiResponse = targetMtdAssignedAtmSampatiResponseFromJson(response.values.first);

        uptimeList = targetMtdAssignedAtmUptimeSampatiResponse!.data!;

        uptimeAllList = uptimeList!;

        isUptimeAtmLoading = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedAtmUptime catch error $e");
    }
  }


  void transactionClearFilter() {
    selectedIndexTransactionSortFilter = -1;
    selectedIndexTransactionGradeFilter = [];
    selectedIndexTransactionGradeString = [];

    selectedIndexTransactionTransactionTrendFilter = null;
    selectedIndexTransactionUptimeTrendFilter = null;
    selectedIndexTransactionBankFilter = [];
    selectedIndexTransactionBankString = [];

    selectedIndexTransactionLocationFilter = [];
    selectedIndexTransactionLocationString = [];

    transactionList?.clear();
    transactionList
        ?.addAll(transactionAllList);

    notifyListeners();
  }

  applyAllFilter({required SampattiFilterTypeEnum filterType}) async
  {
    if(filterType == SampattiFilterTypeEnum.all)
    {
      allAtmList = await applySampattiFilter(filterData: allAtmList, givenData: allAtmAllList);
    }else if(filterType == SampattiFilterTypeEnum.uptime)
    {
      uptimeList = await applySampattiFilter(filterData: uptimeList, givenData: uptimeAllList);
    }else if(filterType == SampattiFilterTypeEnum.transaction)
    {
      transactionList = await applySampattiFilter(filterData: transactionList, givenData: transactionAllList);
    }
    notifyListeners();
  }
  //
  // transactionShowResultFilter() async {
  //
  //   targetMtdAssignedAtmTransactionResponse!.clear();
  //
  //   targetMtdAssignedAtmTransactionResponse!.addAll(targetMtdAssignedAtmTransactionFinal);
  //
  //
  //   if (selectedIndexTransactionSortFilter != -1) {
  //
  //     transactionSortFunction();
  //   }
  //
  //   if (selectedIndexTransactionGradeFilter.length != 0) {
  //
  //     List<Datum> result;
  //
  //     result =
  //         await getTransactionGradeList(selectedIndexTransactionGradeString);
  //
  //     targetMtdAssignedAtmTransactionResponse?.clear();
  //
  //     targetMtdAssignedAtmTransactionResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   //=== add transaction transaction =======
  //
  //   if (selectedIndexTransactionTransactionTrendFilter != null) {
  //     List<Datum> result = [];
  //
  //     result = await transactionTrendFilterValues(min: selectedIndexTransactionTransactionTrendFilter!.min, max: selectedIndexTransactionTransactionTrendFilter!.max);
  //
  //     // if (selectedIndexTransactionTransactionTrendFilter == 0) {
  //     //   result = await transactionTranscationFunction(100, 0, 'm');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 1) {
  //     //   result = await transactionTranscationFunction(-100, -80, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 2) {
  //     //   result = await transactionTranscationFunction(-80, -60, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 3) {
  //     //   result = await transactionTranscationFunction(-60, -40, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 4) {
  //     //   result = await transactionTranscationFunction(-40, -20, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 5) {
  //     //   result = await transactionTranscationFunction(-20, -0, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 6) {
  //     //   result = await transactionTranscationFunction(80, 100, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 7) {
  //     //   result = await transactionTranscationFunction(60, 80, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 8) {
  //     //   result = await transactionTranscationFunction(40, 60, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 9) {
  //     //   result = await transactionTranscationFunction(20, 40, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 10) {
  //     //   result = await transactionTranscationFunction(0, 20, 'in');
  //     // }
  //     // if (selectedIndexTransactionTransactionTrendFilter == 11) {
  //     //   result = await transactionTranscationFunction(100, 0, 'p');
  //     // }
  //
  //     targetMtdAssignedAtmTransactionResponse?.clear();
  //
  //     targetMtdAssignedAtmTransactionResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedIndexTransactionUptimeTrendFilter != null) {
  //     List<Datum> result = [];
  //
  //     result = await UptimeTrendFilterValues(min: selectedIndexTransactionUptimeTrendFilter!.min, max: selectedIndexTransactionUptimeTrendFilter!.max);
  //     // if (selectedIndexTransactionUptimeTrendFilter == 0) {
  //     //   result = await transactionUptimeFunction(100, 0, 'm');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 1) {
  //     //   result = await transactionUptimeFunction(-100, -80, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 2) {
  //     //   result = await transactionUptimeFunction(-80, -60, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 3) {
  //     //   result = await transactionUptimeFunction(-60, -40, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 4) {
  //     //   result = await transactionUptimeFunction(-40, -20, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 5) {
  //     //   result = await transactionUptimeFunction(-20, -0, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 6) {
  //     //   result = await transactionUptimeFunction(80, 100, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 7) {
  //     //   result = await transactionUptimeFunction(60, 80, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 8) {
  //     //   result = await transactionUptimeFunction(40, 60, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 9) {
  //     //   result = await transactionUptimeFunction(20, 40, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 10) {
  //     //   result = await transactionUptimeFunction(0, 20, 'in');
  //     // }
  //     // if (selectedIndexTransactionUptimeTrendFilter == 11) {
  //     //   result = await transactionUptimeFunction(100, 0, 'p');
  //     // }
  //
  //     targetMtdAssignedAtmTransactionResponse?.clear();
  //
  //     targetMtdAssignedAtmTransactionResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedIndexTransactionBankFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getTransactionBankList(selectedIndexTransactionBankString);
  //
  //     targetMtdAssignedAtmTransactionResponse?.clear();
  //
  //     targetMtdAssignedAtmTransactionResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //   if (selectedIndexTransactionLocationFilter.length != 0) {
  //     List<Datum> result;
  //
  //     result = await getTransactionLocationList(
  //         selectedIndexTransactionLocationString);
  //
  //     targetMtdAssignedAtmTransactionResponse?.clear();
  //
  //     targetMtdAssignedAtmTransactionResponse?.addAll(result);
  //
  //     result.clear();
  //   }
  //
  //
  //   notifyListeners();
  // }

  transactionSortFunction() {
    if (selectedIndexTransactionSortFilter == 0) {
      transactionList!
          .sort((a, b) => b.grade!.compareTo(a.grade!));
    }

    if (selectedIndexTransactionSortFilter == 1) {
      transactionList!
          .sort((a, b) => a.grade!.compareTo(b.grade!));
    }

    if (selectedIndexTransactionSortFilter == 2) {
      transactionList!
          .sort((a, b) => b.transactionTrend!.compareTo(a.transactionTrend!));
    }

    if (selectedIndexTransactionSortFilter == 3) {
      transactionList!
          .sort((a, b) => a.transactionTrend!.compareTo(b.transactionTrend!));
    }

    if (selectedIndexTransactionSortFilter == 4) {
      transactionList!
          .sort((a, b) => b.transactionTrend!.compareTo(a.transactionTrend!));
    }

    if (selectedIndexTransactionSortFilter == 5) {
      transactionList!
          .sort((a, b) => a.transactionTrend!.compareTo(b.transactionTrend!));
    }
  }

  List<SampattiData> transactionTranscationFunction(min, max, type) {
    if (type == 'in') {
      return transactionList!
          .where((value) =>
              value.transactionTrend! >= min && value.transactionTrend! <= max)
          .toList();
    }
    if (type == 'p') {
      return transactionList!
          .where((value) => value.transactionTrend! >= min)
          .toList();
    }
    if (type == 'm') {
      return transactionList!
          .where((value) => value.transactionTrend! <= min)
          .toList();
    }
    return [];
  }

  List<SampattiData> transactionUptimeFunction(min, max, type) {
    if (type == 'in') {
      return transactionList!
          .where((value) =>
              value.transactionTrend! >= min && value.transactionTrend! <= max)
          .toList();
    }
    if (type == 'p') {
      return transactionList!
          .where((value) => value.transactionTrend! >= min)
          .toList();
    }
    if (type == 'm') {
      return transactionList!
          .where((value) => value.transactionTrend! <= min)
          .toList();
    }
    return [];
  }

  List<SampattiData> getTransactionGradeList(List<String> searchTerms) {
    return transactionList!.where((e) {
      return searchTerms.any((term) => e.grade!.contains(term));
    }).toList();
  }

  List<SampattiData> getTransactionBankList(List<String> searchTerms) {
    return transactionList!.where((e) {
      return searchTerms.any((term) => e.bankName!.contains(term));
    }).toList();
  }

  List<SampattiData> getTransactionLocationList(List<String> searchTerms) {
    return transactionList!.where((e) {
      return searchTerms.any((term) => e.location!.contains(term));
    }).toList();
  }

  Future<int?> getTargetMtdAssignedTransactionAtm(userName) async {
    try {
      isTransactionAtmLoading = true;
      notifyListeners();

      final response = await _myRepo.getTargetMtdAssignedAtmTransactionData(userName);

      if (response.keys.first == 'true') {

        targetMtdAssignedAtmTransactionSampatiResponse = targetMtdAssignedAtmSampatiResponseFromJson(response.values.first);

        transactionList = targetMtdAssignedAtmTransactionSampatiResponse!.data!;

        transactionAllList = transactionList;

        isTransactionAtmLoading = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getTargetMtdAssignedTransactionAtm catch error $e");
    }
  }

  //========= search ==============================
  searchByAtmIdAll(String input) async {
    input = await input.toLowerCase();

    selectedSortFilter = -1;
    selectedGradeFilter = [];

    selectedTransactionTrendFilter = null;
    selectedUptimeTrendFilter = null;
    selectedBankFilter = [];
    selectedLocationFilter = [];

    List<SampattiData> result = await allAtmAllList
        .where((e) => "${e.atmId ?? ''}".toLowerCase().contains(input))
        .toList();

    allAtmList = result;

    notifyListeners();
  }

  searchByAtmIdUptime(String input) async {
    input = await input.toLowerCase();

    selectedIndexUptimeSortFilter = -1;
    selectedIndexUptimeGradeFilter = [];
    selectedIndexUptimeGradeString = [];
    selectedIndexUptimeTransactionTrendFilter = null;
    selectedIndexUptimeUptimeTrendFilter = null;
    selectedIndexUptimeBankFilter = [];
    selectedIndexUptimeBankString = [];

    selectedIndexUptimeLocationFilter = [];
    selectedIndexUptimeLocationString = [];

    List<SampattiData> result = await uptimeAllList
        .where((e) => "${e.atmId ?? ''}".toLowerCase().contains(input))
        .toList();

    uptimeList = result;
    notifyListeners();
  }

  searchByAtmIdTransaction(String input) async {
    input = await input.toLowerCase();

    selectedIndexTransactionSortFilter = -1;
    selectedIndexTransactionGradeFilter = [];
    selectedIndexTransactionGradeString = [];

    selectedIndexTransactionTransactionTrendFilter = null;
    selectedIndexTransactionUptimeTrendFilter = null;
    selectedIndexTransactionBankFilter = [];
    selectedIndexTransactionBankString = [];

    selectedIndexTransactionLocationFilter = [];
    selectedIndexTransactionLocationString = [];

    List<SampattiData> result = await transactionAllList
        .where((e) => "${e.atmId ?? ''}".toLowerCase().contains(input))
        .toList();

    transactionList = result;
    notifyListeners();
  }

  //============ Filter Methods ======================

  //------------- common method to get list od string  ------

  List<String> getListOfString(List<SampattiData> values, String find) {
    List<Map<String, dynamic>> mapList = convertToMapList(values);

    // Create a set to store unique bank names
    Set<String> uniqueNames = Set();

    // Extract bank names from each map and add them to the set
    for (var atm in mapList) {
      if (atm[find] != null) uniqueNames.add(atm[find]);
    }

    // Convert set to list if needed
    List<String> uniqueNamesList = uniqueNames.toList();

    // Print the unique bank names
    uniqueNamesList.forEach((name) => ExceptionHandler().exceptionLog(msg: "Unique Bank Name $name"));

    return uniqueNamesList;
  }

  List<Map<String, dynamic>> convertToMapList(List<SampattiData> data) {
    List<Map<String, dynamic>> mapList = [];
    for (var datum in data) {
      Map<String, dynamic> map = {
        'atmId': datum.atmId ?? '',
        'grade': datum.grade ?? '',
        'bankName': datum.bankName ?? '',
        'location': datum.location ?? '',
        'transactionTrend': datum.transactionTrend ?? '',
        'uptimeTrend': datum.uptimeTrend ?? '',
        'downTime': datum.downTime ?? '',
        'downTimeInString': datum.downTimeInString ?? '',
        'reason': datum.reason ?? '',
        'mtdperformance': datum.mtdperformance ?? '',
        'colorCode': datum.colorCode ?? '',
        'bankType': datum.bankType ?? '',
      };
      mapList.add(map);
    }
    return mapList;
  }
}

final targetedMtdCardSampatiController =
    ChangeNotifierProvider<TargetedMtdCardSampatiController>((ref) {
  return TargetedMtdCardSampatiController(ref);
});
