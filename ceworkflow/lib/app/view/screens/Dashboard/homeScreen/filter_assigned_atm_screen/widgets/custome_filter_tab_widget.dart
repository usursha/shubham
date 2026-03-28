import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../../models/telemetry/telemetry_model.dart';

class CustomFilterTabWidget extends ConsumerStatefulWidget {
  final Function(int) valueChanged;
  final int initialValue;

  // constructor for custom radio button widget
  const CustomFilterTabWidget(
      {Key? key, required this.valueChanged, this.initialValue = 0})
      : super(key: key);

  @override
  ConsumerState<CustomFilterTabWidget> createState() =>
      _CustomRadioWidgetState();
}

class _CustomRadioWidgetState extends ConsumerState<CustomFilterTabWidget> {
  int _value = 0;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  // function to create custom radio buttons
  Widget customRadioButton(String text, int index) {
    return GestureDetector(
      onTap: () {
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "Assigned Atms Sampatti Screen",
            action: "Clicked on $text"
        ));
        setState(() {
          _value = index;
          widget.valueChanged(_value);
        });
      },
      child: Row(
        children: [
          Expanded(
            child: Container(
              color: (_value == index) ? Colors.white : Color(0XFFEAECF0),
              child: Padding(
                padding: EdgeInsets.only(left: 18, top: 15, bottom: 15),
                child: Text(
                  text,
                  style: GoogleFonts.lato(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          (_value == index) ? AppSize.fw600 : AppSize.fw400,
                      color: (_value == index)
                          ? Color(0XFF2D2D2D)
                          : Color(0XFF737373),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          customRadioButton("Sort By", 0),
          Container(
            height: 0.4,
            color: Colors.grey[400],
          ),
          customRadioButton(
              "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmGrade, 'Grade')}",
              1),
          Container(
            height: 0.2,
            color: Colors.grey[400],
          ),
          customRadioButton(
              "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmTransactionTrend, 'Transaction \nTrend')}",
              2),
          Container(
            height: 0.3,
            color: Colors.grey[400],
          ),
          customRadioButton(
              "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmUptimeTrend, 'Uptime \nTrend')}",
              3),
          Container(
            height: 0.4,
            color: Colors.grey[400],
          ),
          customRadioButton(
              "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}",
              4),
          Container(
            height: 0.4,
            color: Colors.grey[400],
          ),
          customRadioButton(
              "${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsLocation, 'Location')}",
              5),
          Container(
            height: 0.4,
            color: Colors.grey[400],
          ),
        ],
      ),
    );
  }
}
