import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_cash_indent/cash_indent_details_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class CustomeSliderCashIndentWidget extends ConsumerWidget {
  AtmCashIndentList? downCallListElement;
  CustomeSliderCashIndentWidget({super.key, this.downCallListElement});

  @override
  Widget build(BuildContext context, ref) {
    final dashboardScreenLtResponse =
        ref!.watch(languageProvider).dashboardScreenLtResponse;
    return GestureDetector(
      onTap: () async {
        try {
          DialogUtils.showLoader(
              NavigationService.navigatorKey.currentState!.context);
          int? tempDT = await ref
              .read(updateTicketDownTimeController)
              .getUpdateTicketCashIndentDetasils(
                downCallListElement?.atmCode ?? "",
              );

          if (tempDT == 1) {
            Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
            Navigator.push(
              NavigationService.navigatorKey.currentState!.context,
              MaterialPageRoute(
                  builder: (context) => CashIndentDetailsScreen()),
            );
          } else {
            Navigator.of(NavigationService.navigatorKey.currentState!.context)
                .pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.red,
                content: Text('Something went wrong ,Try again !!!!'),
              ),
            );
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text('Something went wrong ,Try again !!!!'),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.circular(3)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Container(
            color: Colors.white,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              title: Padding(
                padding: const EdgeInsets.only(left: 21),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: getCard(
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsAtmCode, 'Atm Code')}. : ',
                              '${downCallListElement?.atmCode ?? ''}'),
                        ),
                        Expanded(
                          child: getCard(
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsCashFillDate, 'Cash Fill Date')}',
                              downCallListElement?.cashFillDate ?? ''),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: getCard(
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsIndentTotal, 'Indent Total')}',
                              '${downCallListElement?.indentTotal ?? ''}'),
                        ),
                        Expanded(
                          child: getCard(
                              '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmIndentDetailsAccount, 'Account')} :',
                              '${downCallListElement?.account ?? ''}'),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    getCard(
                        '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardCra, 'CRA')}',
                        '${downCallListElement?.cra ?? ''}'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  Widget getCard(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyleWrapper.textStyle400(color: CeColors.titleColor,fontSize: 15.sp),
        ),
        Text(
          subtitle,
          style: TextStyleWrapper.textStyle600(color: CeColors.valueColor,fontSize: 15.sp),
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
