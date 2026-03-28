import 'package:ceworkflow/app/models/dashboard_models/cash_indent_details_model.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class CashIndentDetailsScreen extends ConsumerStatefulWidget {
  const CashIndentDetailsScreen({super.key});

  @override
  _CashIndentDetailsScreenState createState() =>
      _CashIndentDetailsScreenState();
}

class _CashIndentDetailsScreenState
    extends ConsumerState<CashIndentDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCashIndentListCashIndentDetails, 'Cash Indent Details')}',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
      body: ref
                  .watch(updateTicketDownTimeController)
                  .cashIndentDetailsResponse
                  .length !=
              0
          ? SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: ref
                          .watch(updateTicketDownTimeController)
                          .cashIndentDetailsResponse
                          .length,
                      itemBuilder: (context, index) {
                        return Container(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              getCustomCard(
                                  ref
                                      .watch(updateTicketDownTimeController)
                                      .cashIndentDetailsResponse[index],
                                  lpc,
                                  dashboardScreenLtResponse)
                            ],
                          ),
                        );
                      }),
                  SizedBox(
                    height: 20,
                  )
                ],
              ),
            )
          : Center(
              child: Container(
                  child: Text(
              "No data Found !!",
            ))),
    );
  }

  Widget getCustomCard(CashIndentDetailsResponse item, lpc,
      DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 4,
        shadowColor: Colors.black,
        color: Colors.white,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: ListTile(
            title: Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsAtmCode, 'ATM Code')}: ${item.atmCode}'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsAccount, 'Account')}',
                          '${item.account}'),
                    ),
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsCashFillDate, 'Cash Fill Date')}',
                          formatDate('${item.cashFillDate}')),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsIndentTotal, 'Indent Total')}',
                          '${item.indentTotal}'),
                    ),
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCra, 'CRA')}',
                          '${item.cra}'),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsCash100, 'cash 100')}',
                          '${item.cash100}'),
                    ),
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsCash200, 'cash 200')}',
                          '${item.cash200}'),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsCash500, 'cash 500')}',
                          '${item.cash500}'),
                    ),
                    Expanded(
                      child: getCard(
                          '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsCash2000, 'cash 2000')}',
                          '${item.cash2000}'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget getCard(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 13,
              fontWeight: AppSize.fw400,
              color: Color(0XFFB3B3B3),
            ),
          ),
        ),
        Text(
          subtitle,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 14,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ],
    );
  }

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('dd/MM/yyyy');
      return formatter.format(dateTime);
    }

    return "";
  }
}
