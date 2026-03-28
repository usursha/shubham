import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/uptime_widgets/uptime_bank_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/uptime_widgets/uptime_grade_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/uptime_widgets/uptime_location_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/uptime_widgets/uptime_sort_by_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/uptime_widgets/uptime_transaction_trend_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/uptime_widgets/uptime_uptime_trend_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/custome_filter_tab_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class UptimeAssignedAtmFilterScreen extends ConsumerStatefulWidget {
  const UptimeAssignedAtmFilterScreen({super.key});

  @override
  _UptimeAssignedAtmFilterScreenState createState() =>
      _UptimeAssignedAtmFilterScreenState();
}

class _UptimeAssignedAtmFilterScreenState
    extends ConsumerState<UptimeAssignedAtmFilterScreen> {
  int _selectedValue = 0;

  // function to handle changes in custom radio button value
  void _onRadioValueChanged(int value) {
    setState(() {
      _selectedValue = value;
    });
  }

  List<Widget> getWidget = [
    UptimeSortByFilterWidget(),
    UptimeGradeFilterWidget(),
    UptimeTransactionTrendFilterWidget(),
    UptimeUptimeTrendFilterWidget(),
    UptimeBankFilterWidget(),
    UptimeLocationFilterWidget(),
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(
            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter List')}',
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ),
        body: SafeArea(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 7,
            ),
            AppVersionWidget(),
            SizedBox(
              height: 7,
            ),
            Expanded(
                child: Row(
              children: [
                Column(
                  children: [
                    Expanded(
                        child: Container(
                            color: Color(0XFFEAECF0),
                            width: size.width * 0.3,
                            child: CustomFilterTabWidget(
                              valueChanged: _onRadioValueChanged,
                              initialValue: _selectedValue,
                            ))),
                  ],
                ),
                Container(
                    width: size.width * 0.7,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: getWidget[_selectedValue]),
              ],
            )),
            Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: OutlinedButton(
                        child: Text(
                            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardClear, 'Clear')}'),
                        style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              width: 1.0,
                              color: Color(0XFFFF0026),
                              style: BorderStyle.solid,
                            ),
                            foregroundColor: Color(0XFFFF0026),
                            textStyle: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: AppSize.fw600,
                                color: Color(0XFF2D2D2D),
                              ),
                            ),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)))),
                        onPressed: () {
                          // Navigator.of(context).push(
                          //   MaterialPageRoute(builder: (context) => const NewScreen()));

                          ref
                              .watch(targetedMtdCardSampatiController)
                              .uptimeClearFilter();
                          ref
                              .watch(targetedMtdCardSampatiController)
                              .notifyListeners();
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(
                      child: OutlinedButton(
                        child: Text(
                            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardShowResults, 'Show Results')}'),
                        style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              width: 1.0,
                              color: Color(0XFFFF0026),
                              style: BorderStyle.solid,
                            ),
                            foregroundColor: Colors.white,
                            backgroundColor: Color(0XFFFF0026),
                            textStyle: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: AppSize.fw600,
                                color: Color(0XFF2D2D2D),
                              ),
                            ),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)))),
                        onPressed: () {
                          // Navigator.of(context).push(
                          //   MaterialPageRoute(builder: (context) => const NewScreen()));

                          ref
                              .read(targetedMtdCardSampatiController)
                              .applyAllFilter(filterType: SampattiFilterTypeEnum.uptime);

                          ref
                              .read(targetedMtdCardSampatiController)
                              .notifyListeners();

                          Navigator.pop(context);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                  ],
                ),
              ),
            ),
          ],
        )));
  }
}
