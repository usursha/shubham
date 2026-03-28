import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/atm_details/atm_details_filter_widget/atm_category.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/atm_details/atm_details_filter_widget/atm_date.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/atm_details/atm_details_filter_widget/atm_owner.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/atm_details/atm_details_filter_widget/atm_sub_category.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/atm_details/atm_details_filter_widget/atm_time.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/atm_details/custom_atm_filter_tab.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';
import '../../../../../view_model/dashboard_controller/home_screen_controller.dart';
import '../../homeScreen/filter_task_summary_screen/widgets/custome_filter_tab_task_summary_widget.dart';
class AtmDetailFilterScreen extends ConsumerStatefulWidget {
  const AtmDetailFilterScreen({super.key});

  @override
  ConsumerState<AtmDetailFilterScreen> createState() => _AtmDetailFilterScreenState();
}


class FilterTimeModel{
  String title;
  int start;
  int end;

  FilterTimeModel({required this.title, required this.start, required this.end});
}

class _AtmDetailFilterScreenState extends ConsumerState<AtmDetailFilterScreen> {
  int _selectedValue = 0;
  bool _isOwnerSelected = false;
  void _onRadioValueChanged(int value) {
    setState(() {
      _selectedValue = value;
     // _isOwnerSelected = (value == 2);
    });
  }


  List<String> tabTitles = [
    'All',
    'Cash',
    'Communication',
    'Hardware Fault',
    'Supervisory',
    'Others'
  ];
  final List<String> timeIntervals = [
    '1pm - 2pm ',
    '3pm - 4pm',
    '5pm - 6pm',
    '7pm - 8pm',
    '9am - 10am',
    '11am -12pm'
  ];
  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }


  List<Widget> getWidget = [
    AtmCategoryFilter(),
    AtmSubCategoryFilter(),
    AtmOwnerFilter(),
    AtmTimeFilter(),
    AtmDateFilter()
  ];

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
            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                screen: "Filter List Screen Atm History",
                action: "Taped on Screen back button"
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
              )),
        ),
        title: Text(
          'Filter List',
          // style: GoogleFonts.lato(
          //   textStyle: const TextStyle(
          //     fontSize: 17,
          //     fontWeight: AppSize.fw600,
          //     color: Color(0XFF2D2D2D),
          //   ),
          // ),
          style: TextStyleWrapper.textStyle600(
            fontSize: 17.px,
            color: Color(0XFF2D2D2D),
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
                                  child: CustomAtmFilterTab(
                                    valueChanged: _onRadioValueChanged,
                                    initialValue: _selectedValue,
                                    tabTitles: tabTitles,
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
                              // textStyle: GoogleFonts.lato(
                              //   textStyle: const TextStyle(
                              //     fontSize: 17,
                              //     fontWeight: AppSize.fw600,
                              //     color: Color(0XFF2D2D2D),
                              //   ),
                              // ),
                              textStyle: TextStyleWrapper.textStyle600(
                                  fontSize: 17.px,
                                  color: Color(0XFF2D2D2D)
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                          onPressed: () {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Filter List Screen Atm History",
                                action: "Taped on Clear button"
                            ));
                            ref.read(assignedAtmController).clearAtmDetailsFilter(type: _selectedValue.toString());
                            ref.read(assignedAtmController).notifyListeners();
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
                              textStyle: TextStyleWrapper.textStyle600(
                                  fontSize: 17.px,
                                  color: Color(0XFF2D2D2D)
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                          onPressed: () {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Filter List Screen Atm History",
                                action: "Taped on Show Results button"
                            ));
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(builder: (context) => const NewScreen()));
                            final sort = ref.watch(assignedAtmController).selectedSortBy;
                            String selectedTabTitle = tabTitles[sort];
                            final time = ref.watch(assignedAtmController).selectedSortBy;
                            String selectedTime = timeIntervals[time];
                            // final sub_category = ref.read(assignedAtmController).atmSubCategoryModel!;
                            //
                            //ref.read(homeScreenController).filterTaskSummery(filterTypeEnum: widget.filterTypeEnum);
                            ref.read(assignedAtmController).filterTicketHistory(type: selectedTabTitle);
                            //ref.read(assignedAtmController).filterTicketHistory(type: selectedTime);
                            //ref.read(assignedAtmController).getAssignedAtmTicketHistory(sort.toString());
                            // ref.read(assignedAtmController).atmSubCategoryModel!;
                            ref.read(assignedAtmController).notifyListeners();

                            Navigator.of(context).pop(sort);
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
          )),
    );
  }
}
