import 'package:ceworkflow/app/models/tab_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class CustomAtmFilterTab extends ConsumerStatefulWidget {
  final Function(int) valueChanged;
  final int initialValue;
  final List<String> tabTitles;

  const CustomAtmFilterTab(
      {Key? key, required this.valueChanged, this.initialValue = 0,required this.tabTitles,})
      : super(key: key);

  @override
  ConsumerState<CustomAtmFilterTab> createState() => _CustomAtmFilterTabState();
}

class _CustomAtmFilterTabState extends ConsumerState<CustomAtmFilterTab> {
  int _value = 0;
  bool _isSubCategoryEnabled = false;
  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }
  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 2),
        closeIconColor: ColorWrapper.hitachiRed,
        backgroundColor: ColorWrapper.hitachiRed,
      ),
    );
  }
  Widget customChoiceChip(String text, int index, {bool enabled = true}) {
    return GestureDetector(
      // onTap: () {
      //   setState(() {
      //     _value = index;
      //     widget.valueChanged(_value);
      //   });
      // },
      onTap: () {
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "ATM History Screen",
            action: "Taped on ${ref.watch(telemetryServiceController).filterListScreenTabs(value: index)} tab"
        ));
        if (enabled) {
          setState(() {
            _value = index;
            widget.valueChanged(_value);

            // Enable Sub-Category chip when Owner is selected
            if (index == 2) {
              _isSubCategoryEnabled = true;
            }
          });
        } else {
          // Show Snackbar if Sub-Category is disabled and user taps on it
          if (index == 1) {
            _showSnackbar(context, "Please select the Owner first.");
          }
        }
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

                  style: (_value == index) ? TextStyleWrapper.textStyle600(
                    fontSize: 16,
                    color: (_value == index)?Color(0XFF2D2D2D):Color(0XFF737373)
                  ) : TextStyleWrapper.textStyle400(
                    fontSize: 16,
                      color: (_value == index)?Color(0XFF2D2D2D):Color(0XFF737373)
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
    return ResponsiveSizer(
      context: context,
      builder: (context,orentation,screenType){
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            customChoiceChip("Category", 0),
            Container(
              height: 0.4,
              color: Colors.grey[400],
            ),
            customChoiceChip("Sub-\nCategory", 1,
                enabled: _isSubCategoryEnabled),
            Container(
              height: 0.2,
              color: Colors.grey[400],
            ),
            customChoiceChip("Owner", 2),
            Container(
              height: 0.3,
              color: Colors.grey[400],
            ),
            customChoiceChip("Time", 3),
            Container(
              height: 0.4,
              color: Colors.grey[400],
            ),
            customChoiceChip("Date", 4),
            Container(
              height: 0.4,
              color: Colors.grey[400],
            ),

          ],
        );
      },
    );
  }
}
