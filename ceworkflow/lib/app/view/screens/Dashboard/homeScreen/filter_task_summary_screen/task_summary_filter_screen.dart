import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/atm_id_filter_task_summery.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/bank_filter_task_summery.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/custome_filter_tab_task_summary_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/down_time_filter_task_summery_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/error_type_filter_task_summery.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/owner_filter_task_summery.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/site_name_filter_task_summery.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/sort_by_filter_task_summary_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_task_summary_screen/widgets/vendor_filter_task_summery.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class TaskSummaryFilterScreen extends ConsumerStatefulWidget {
  FilterTypeEnum filterTypeEnum;
  TaskSummaryFilterScreen({super.key, required this.filterTypeEnum});

  @override
  ConsumerState<TaskSummaryFilterScreen> createState() =>
      _TaskSummaryFilterScreenState();
}

class _TaskSummaryFilterScreenState extends ConsumerState<TaskSummaryFilterScreen> {
  int _selectedValue = 0;

  // function to handle changes in custom radio button value
  void _onRadioValueChanged(int value) {
    setState(() {
      _selectedValue = value;
    });
  }

  List<Widget> getWidget = [
    SortByFilterWidget(),
    DownTimeFilterTaskSummeryWidget(),
    AtmIdFilterTaskSummery(),
    BankFilterTaskSummery(),
    SiteNameFilterTaskSummery(),
    OwnerFilterTaskSummery(),
    VendorFilterTaskSummery(),
    ErrorTypeFilterTaskSummery(),
  ];

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    Size size = MediaQuery.of(context).size;

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          leading: GestureDetector(
            onTap: ()
            {
              Navigator.pop(context);
            },
            child: SizedBox(
                height: 24,
                width: 24,
                child: Center(
                  child: SvgPicture.asset("assets/images/back_icon.svg",
                    height: 24,
                    width: 24,),
                )),
          ),
          title: Text(
            'Filter List',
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
            Expanded(
                child: Row(
              children: [
                Column(
                  children: [
                    Expanded(
                        child: Container(
                            color: Color(0XFFEAECF0),
                            width: size.width * 0.3,
                            child: CustomFilterTabTaskSummaryWidget(
                              valueChanged: _onRadioValueChanged,
                              initialValue: _selectedValue,
                            ))),
                  ],
                ),
                Container(
                    width: size.width * 0.7,
                    alignment: Alignment.centerLeft,
                    child: Column(
                  children: [
                    Expanded(child: getWidget[_selectedValue]),
                  ],
                )),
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
                        child: Text('Clear'),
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
                          ref.read(homeScreenController).clearFilter(filterTypeEnum: widget.filterTypeEnum);
                          ref.read(homeScreenController).notifyListeners();
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(
                      child: OutlinedButton(
                        child: Text('Show Results'),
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
                        onPressed: () async{
                          // Navigator.of(context).push(
                          //   MaterialPageRoute(builder: (context) => const NewScreen()));

                          //ref.read(homeScreenController).filterTaskSummery(filterTypeEnum: widget.filterTypeEnum);
                          await ref.read(homeScreenController).filterTaskSummery(filterTypeEnum: widget.filterTypeEnum);
                          ref.read(homeScreenController).notifyListeners();
                         Navigator.of(context).pop();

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
