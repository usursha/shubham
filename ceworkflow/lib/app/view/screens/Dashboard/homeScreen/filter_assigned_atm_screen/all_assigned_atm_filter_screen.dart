import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/all_bank_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/all_grade_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/all_location_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/all_transaction_trend_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/all_uptime_trend_filter_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/custome_filter_tab_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/widgets/all_sort_by_filter_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class AllAssignedAtmFilterScreen extends ConsumerStatefulWidget {
  SampattiFilterTypeEnum filterTypeEnum;
  AllAssignedAtmFilterScreen({super.key, required this.filterTypeEnum});

  @override
  _AllAssignedAtmFilterScreenState createState() =>
      _AllAssignedAtmFilterScreenState();
}

class _AllAssignedAtmFilterScreenState
    extends ConsumerState<AllAssignedAtmFilterScreen> {
  int _selectedValue = 0;

  // function to handle changes in custom radio button value
  void _onRadioValueChanged(int value) {
    setState(() {
      _selectedValue = value;
    });
  }

  List<Widget> getWidget = [
    AllSortByFilterWidget(),
    AllGradeFilterWidget(),
    AllTransactionTrendFilterWidget(),
    AllUptimeTrendFilterWidget(),
    AllBankFilterWidget(),
    AllLocationFilterWidget(),
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Scaffold(
        backgroundColor: CeColors.backgroundColor,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter List')}',
            style: TextStyleWrapper.textStyle600(fontSize: 17.sp),
          ),
          leadingWidth: 40,
          leading: GestureDetector(
              onTap: (){
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Assigned Atms Sampatti Screen Filter",
                    action: "Taped on screens back button"
                ));
                 Navigator.pop(context);
              },
              child: SizedBox(
                  height: 24,
                  width: 24,
                  child: Center(
                    child: SvgPicture.asset("assets/images/back_icon.svg",
                      height: 24,
                      width: 24,),
                  ))),
        ),
        bottomNavigationBar: Container(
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
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Assigned Atms Sampatti Screen Filter",
                          action: "Taped on show clear result button"
                      ));
                      ref
                          .watch(targetedMtdCardSampatiController)
                          .allClearFilter(filterType: widget.filterTypeEnum);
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
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Assigned Atms Sampatti Screen Filter",
                          action: "Taped on show results button"
                      ));
                      // Navigator.of(context).push(
                      //   MaterialPageRoute(builder: (context) => const NewScreen()));

                      ref
                          .read(targetedMtdCardSampatiController)
                          .applyAllFilter(filterType: widget.filterTypeEnum);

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
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
                width: 30.w,
                height: 100.h,
                color: CeColors.filterHeadingBgColor,
                child: SingleChildScrollView(
                  child: CustomFilterTabWidget(
                    valueChanged: _onRadioValueChanged,
                    initialValue: _selectedValue,
                  ),
                )),
            Container(
                width: 70.w,
                height: 100.h,
                child: SingleChildScrollView(
                    child: getWidget[_selectedValue])
            ),
          ],
        ));
  }
}
