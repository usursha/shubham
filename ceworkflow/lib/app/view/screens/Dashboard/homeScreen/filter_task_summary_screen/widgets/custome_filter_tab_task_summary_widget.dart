import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomFilterTabTaskSummaryWidget extends StatefulWidget {
  final Function(int) valueChanged;
  final int initialValue;

  // constructor for custom radio button widget
  const CustomFilterTabTaskSummaryWidget(
      {Key? key, required this.valueChanged, this.initialValue = 0})
      : super(key: key);

  @override
  State createState() => _CustomFilterTabTaskSummaryWidgetState();
}

class _CustomFilterTabTaskSummaryWidgetState extends State<CustomFilterTabTaskSummaryWidget> {
  int _value = 0;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  // function to create custom radio buttons
  Widget customChoiceChip(String text, int index) {
    return GestureDetector(
      onTap: () {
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        customChoiceChip("Sort By", 0),
        Container(
          height: 0.4,
          color: Colors.grey[400],
        ),
        customChoiceChip("Down Time", 1),
        Container(
          height: 0.2,
          color: Colors.grey[400],
        ),
        customChoiceChip("ATM ID", 2),
        Container(
          height: 0.3,
          color: Colors.grey[400],
        ),
        customChoiceChip("Bank", 3),
        Container(
          height: 0.4,
          color: Colors.grey[400],
        ),
        customChoiceChip("Site Name", 4),
        Container(
          height: 0.4,
          color: Colors.grey[400],
        ),
        customChoiceChip("Owner", 5),
        Container(
          height: 0.4,
          color: Colors.grey[400],
        ),
        customChoiceChip("Vendor", 6),
        Container(
          height: 0.4,
          color: Colors.grey[400],
        ),
         customChoiceChip("Error Type", 7),
        Container(
          height: 0.4,
          color: Colors.grey[400],
        ),
      ],
    );
  }
}
