

import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/atm_details_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/sampati/data/models/target_mtd_assigned_atm_sampati_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../models/telemetry/telemetry_model.dart';

class CustomPaginatedDataTableWidget extends ConsumerStatefulWidget {
  List<SampattiData>? targetMtdAssignedAtmResponse;
  ScrollController controller;
  int? index;

  CustomPaginatedDataTableWidget({super.key, this.targetMtdAssignedAtmResponse, this.index, required this.controller});

  @override
  ConsumerState<CustomPaginatedDataTableWidget> createState() =>
      _PaginatedDataTableWidgetState();
}

class _PaginatedDataTableWidgetState
    extends ConsumerState<CustomPaginatedDataTableWidget> {
  int _currentPage = 1;
  int _pageSize = 1000;

  bool show = true;

  @override
  Widget build(BuildContext context) {
    _pageSize = widget.targetMtdAssignedAtmResponse!.length;
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
          border: Border.all(color: CeColors.borderColor),
          color: CeColors.cardColor
      ),
      child: Column(
        children: [
          Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  color: Color(0xFFFFEBEE)),
              child: Row(
                children: [
                  Padding(
                    padding:
                    const EdgeInsets.only(top: 11, bottom: 11, left: 6),
                    child: GestureDetector(
                      onTap: () {
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Assigned Atms Sampatti Screen",
                            action: "Clicked on expand or shrink arrow"
                        ));
                        show = !show;
                        setState(() {});
                      },
                      child: Container(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Row(
                            children: [
                              Text(
                                "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsAtmInformation, 'ATM Information')}",
                                style: TextStyleWrapper.textStyle600(fontSize: 15.sp,color: CeColors.lightBlackColor),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Icon(
                                show
                                    ? Icons.arrow_back_ios
                                    : Icons.arrow_forward_ios,
                                size: 15.sp,
                                color: Colors.redAccent,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )),

          Theme(
            data: Theme.of(context).copyWith(
                cardTheme: CardTheme(margin: EdgeInsets.zero)
            ),
            child: PaginatedDataTable(
              columnSpacing: 20,
              showFirstLastButtons: false,
              primary: false,
              controller: widget.controller,
              headingRowHeight: 40,
              dataRowMinHeight: 38,
              dataRowMaxHeight: 38,
              showEmptyRows: false,
              horizontalMargin: 16,
              showCheckboxColumn: true,
              rowsPerPage: _pageSize,
              availableRowsPerPage:  [widget.targetMtdAssignedAtmResponse!.length, 200, 300, 400],
              onRowsPerPageChanged: (value) {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Assigned Atms Sampatti Screen Filter",
                    action: "Taped on change row count and selected $value"
                ));
                setState(() {
                  _pageSize = value!;
                });
              },
              headingRowColor: MaterialStateProperty.resolveWith<Color>(
                      (Set<MaterialState> states) {
                    return Color(0XFFD9D9D9); // Setting row color to red
                  }),
              // arrowHeadColor: Colors.blue,
              columns: [
                DataColumn(
                    label: getRow(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmId, 'ATM ID')}')),
                DataColumn(
                    label: getRow(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmGrade, 'Grade')}')),
                if (show)
                  DataColumn(
                      label: getRow(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}')),
                if (show)
                  DataColumn(
                      label: getRow(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsLocation, 'Location')}')),
                DataColumn(
                    label: getRow(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmMtdTxnPerformance, 'MTD Txn\nPerformance')}')),
                if(widget.index != 2)
                DataColumn(
                    label: getRow(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmUptimeTrend, 'Uptime \nTrend')}')),
                if(widget.index != 1)
                DataColumn(
                    label: getRow(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmTransactionTrend, 'Transaction \nTrend')}')),
              ],
              source: _DataSource(
                  widget.targetMtdAssignedAtmResponse, show, widget.index!, ref),
            ),
          ),
        ],
      ),
    );
  }

  Widget getRow(String name) {
    return Center(
      child: Text(
        name,
        maxLines: 2,
        style: GoogleFonts.lato(
          textStyle: const TextStyle(
            fontSize: 13,
            fontWeight: AppSize.fw600,
            color: AppColor.blackColor,
          ),
        ),
      ),
    );
  }
}

class _DataSource extends DataTableSource {
  List<SampattiData>? targetMtdAssignedAtmResponse;
  bool show;
  int mainIndex;
  WidgetRef ref;

  _DataSource(this.targetMtdAssignedAtmResponse, this.show, this.mainIndex, this.ref);

  @override
  DataRow getRow(int index) {
    final SampattiData? row = targetMtdAssignedAtmResponse![index];
    return DataRow.byIndex(
      index: index,
      color: WidgetStateProperty.all(Colors.white),
      cells: [
        DataCell(
            GestureDetector(
              onLongPress: () async
              {
                await Clipboard.setData(ClipboardData(text: row!.atmId.toString()));
              },
              onTap: () async
              {
                DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                int? tempDT = await ref
                    .read(assignedAtmController)
                    .getAssignedAtmDetails(row!.atmId.toString());

                await ref
                    .read(assignedAtmController)
                    .getAssignedAtmTicketHistory(row!.atmId.toString());

                if (tempDT == 1) {
                  Navigator.of(NavigationService.navigatorKey.currentState!.context)
                      .pop();
                  Navigator.push(
                    NavigationService.navigatorKey.currentState!.context,
                    MaterialPageRoute(builder: (context) => AtmDetailsScreen()),
                  );
                } else {
                  Navigator.of(NavigationService.navigatorKey.currentState!.context)
                      .pop();

                  DialogUtils.showCustomError(
                      NavigationService.navigatorKey.currentContext!,
                      'Details not found',
                      '');
                }
              },
              child: Container(
                child: Text(row!.atmId.toString(),
                  style: TextStyleWrapper.textStyle400(fontSize: 16.sp,color: CeColors.grayColor),),
              ),
            )),
        DataCell(Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                getIcon(row.grade) ?? 'assets/images/New.png',
                width: 20.0,
                height: 20.0,
                fit: BoxFit.contain,
              ),
            ),
          ],
        )),
        if (show)
          DataCell(Text(row.bankName.toString(),
              style: TextStyle(
                  color: Color(0XFF737373),
                  fontSize: 15,
                  fontWeight: AppSize.fw400))),
        if (show)
          DataCell(Text(row.location.toString(),
              style: TextStyle(
                  color: Color(0XFF737373),
                  fontSize: 15,
                  fontWeight: AppSize.fw400))),
        DataCell(Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
                textAlign: TextAlign.start,
                '${row.mtdperformance! >= 0 ? '+' : ''}${row.mtdperformance.toString()}%',
                style: TextStyle(
                    color:
                    row.mtdperformance! >= 0 ? Colors.green : Colors.red)),
            SizedBox(
              width: 4,
            ),
            Container(
                color: row.mtdperformance! >= 0 ? Colors.green : Colors.red,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Icon(
                    row.mtdperformance! >= 0
                        ? Icons.trending_up
                        : Icons.trending_down,
                    size: 11,
                    color: Colors.white,
                  ),
                ))
          ],
        )),
        if(mainIndex != 2)
        DataCell(Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
                "${row.uptimeTrend! >= 0 ? '+' : ''}${row.uptimeTrend.toString()}%",
                style: TextStyle(
                  color: row.uptimeTrend! >= 0 ? Colors.green : Colors.red,
                )),
          ],
        )),
        if(mainIndex != 1)
        DataCell(Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
                "${row.transactionTrend! >= 0 ? '+' : ''}${row.transactionTrend.toString()}%",
                style: TextStyle(
                    color: row.transactionTrend! >= 0
                        ? Colors.green
                        : Colors.red)),
          ],
        )),
      ],
    );
  }

  @override
  int get rowCount => targetMtdAssignedAtmResponse!.length;

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;

  String? getIcon(String? type) {
    if (type == 'Bronze') return 'assets/images/Bronze.png';
    if (type == 'Gold') return 'assets/images/Gold.png';
    if (type == 'New') return 'assets/images/New.png';
    if (type == 'Silver') return 'assets/images/Silver.png';
    if (type == 'Platinum') return 'assets/images/Platinum.png';
    if (type == 'Presidential') return 'assets/images/Presidential.png';

    return null;
  }
}