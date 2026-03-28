import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/constants.dart';
import '../../../../../Utils/Constants/size.dart';
import '../../../../../commons/download_file/download_file.dart';
import '../../../model/Reports_request_model.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  String? valueData;
  DateTime? pickedDate;
  TextEditingController? _editingController;
  List<String> ceList = [];
  String userName = "";

  DateTime? selectedStartDate;
  TimeOfDay? selectedStartTime;

  DateTime? selectedEndDate;
  TimeOfDay? selectedEndTime;

  bool isSummaryDownloaded = false;
  bool isAuditDownloaded = false;

  @override
  void initState() {
    getCeList();
    super.initState();
  }

  ///To send date and time both in request body
  String getDateTimeFormatter(DateTime? dateTime, TimeOfDay? timeOfDay) {
    String resultDateTime = "";
    if (dateTime != null || timeOfDay != null) {
      resultDateTime =
          "${dateTime!.year}/${dateTime.month}/${dateTime.day} ${timeOfDay!.hour}:${timeOfDay.minute}:00";
    }
    return resultDateTime;
  }

  ///To Activate Download Button
  bool isStartDateTimeSelected() {
    return (selectedStartDate != null &&
        selectedStartTime != null &&
        selectedEndDate != null &&
        selectedEndTime != null);
  }

  downLoadSummaryReport() async {
    try {
      setState(() {
        isSummaryDownloaded = true;
      });
      var response = await DownloadTicketDocument.reportsSummaryApiCall(
          requestBody: ReportsRequestModel(
              username: userName,
              reportUser: valueData,
              startDate:
                  getDateTimeFormatter(selectedStartDate, selectedStartTime),
              endDate: getDateTimeFormatter(selectedEndDate, selectedEndTime)));
      //print("downLoadSummaryReport")
      DownloadFileFromResponse()
          .downLoadFile(base64Data: response, extension: 'summary.xlsx');
      setState(() {
        isSummaryDownloaded = false;
      });
    } catch (e) {
      setState(() {
        isSummaryDownloaded = false;
      });
      print("Download Excel Error $e");
    }
  }

  downLoadAuditReport() async {
    try {
      setState(() {
        isAuditDownloaded = true;
      });
      var response = await DownloadTicketDocument.reportsAuditApiCall(
          requestBody: ReportsRequestModel(
              username: userName,
              reportUser: valueData,
              startDate:
                  getDateTimeFormatter(selectedStartDate, selectedStartTime),
              endDate: getDateTimeFormatter(selectedEndDate, selectedEndTime)));
      DownloadFileFromResponse()
          .downLoadFile(base64Data: response, extension: 'audit.xlsx');
      setState(() {
        isAuditDownloaded = false;
      });
    } catch (e) {
      print("Download Excel Error $e");
    }
  }

  Future<void> _selectStartDateTime(BuildContext context) async {
    // Show a dialog containing Date and Time pickers
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select Date and Time'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Date Picker
              ListTile(
                title: Text('Select Date'),
                subtitle: (selectedStartDate != null)
                    ? Text(
                        '${selectedStartDate!.day}/${selectedStartDate!.month}/${selectedStartDate!.year}')
                    : Text(
                        '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'),
                onTap: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedStartDate,
                    firstDate: DateTime(2015),
                    lastDate: selectedEndDate != null
                        ? selectedEndDate!
                        : DateTime.now(),
                  );

                  if (pickedDate != null && pickedDate != selectedStartDate) {
                    // Update state with selected date
                    setState(() {
                      selectedStartDate = pickedDate;
                      selectedStartTime ??= TimeOfDay.now();
                    });

                    Navigator.of(context)
                        .pop(); // Close the dialog after selection
                    _selectStartDateTime(
                        context); // Show the dialog again for time selection
                  }
                },
              ),
              // Time Picker
              ListTile(
                title: Text('Select Time'),
                subtitle: selectedStartTime != null
                    ? Text(selectedStartTime!.format(context))
                    : Text(TimeOfDay.now().format(context)),
                onTap: () async {
                  final TimeOfDay? pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                      builder: (BuildContext context, Widget? child) {
                        return MediaQuery(
                          data: MediaQuery.of(context)
                              .copyWith(alwaysUse24HourFormat: true),
                          child: child!,
                        );
                      },
                      initialEntryMode: TimePickerEntryMode.input);

                  if (pickedTime != null && pickedTime != selectedStartTime) {
                    // Update state with selected time
                    setState(() {
                      selectedStartTime = pickedTime;
                    });
                    Navigator.of(context)
                        .pop(); // Close the dialog after selection
                  }
                },
              ),
            ],
          ),
          actions: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.of(context)
                    .pop(); // Close the dialog without selection
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Handle selection confirmation if needed
                print('Selected Date: $selectedStartTime');
                print('Selected Time: $selectedStartTime');
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _selectEndDateTime(BuildContext context) async {
    // Show a dialog containing Date and Time pickers
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select Date and Time'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Date Picker
              ListTile(
                title: Text('Select Date'),
                subtitle: selectedEndDate != null
                    ? Text(
                        '${selectedEndDate!.day}/${selectedEndDate!.month}/${selectedEndDate!.year}')
                    : Text(
                        '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'),
                onTap: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedEndDate,
                    firstDate: selectedStartDate != null
                        ? selectedStartDate!
                        : DateTime(2015),
                    lastDate: DateTime.now(),
                  );

                  if (pickedDate != null && pickedDate != selectedEndDate) {
                    // Update state with selected date
                    setState(() {
                      selectedEndDate = pickedDate;
                      selectedEndTime ??= TimeOfDay.now();
                    });
                    Navigator.of(context)
                        .pop(); // Close the dialog after selection
                    _selectEndDateTime(
                        context); // Show the dialog again for time selection
                  }
                },
              ),
              // Time Picker
              ListTile(
                title: Text('Select Time'),
                subtitle: selectedEndTime != null
                    ? Text(selectedEndTime!.format(context))
                    : Text(TimeOfDay.now().format(context)),
                onTap: () async {
                  final TimeOfDay? pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                      builder: (BuildContext context, Widget? child) {
                        return MediaQuery(
                          data: MediaQuery.of(context)
                              .copyWith(alwaysUse24HourFormat: true),
                          child: child!,
                        );
                      },
                      initialEntryMode: TimePickerEntryMode.input);

                  if (pickedTime != null && pickedTime != selectedEndTime) {
                    // Update state with selected time
                    setState(() {
                      selectedEndTime = pickedTime;
                    });
                    Navigator.of(context)
                        .pop(); // Close the dialog after selection
                  }
                },
              ),
            ],
          ),
          actions: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.of(context)
                    .pop(); // Close the dialog without selection
              },
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Handle selection confirmation if needed
                print('Selected Date: $selectedEndTime');
                print('Selected Time: $selectedEndTime');
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  ///DropDownList
  getCeList() async {
    log("ceList11${ceList.length}");
    final prefs = await SharedPreferences.getInstance();
    ceList = prefs.getStringList('ceList') ?? [];
    userName = prefs.getString(UserDetails.userName) ?? "";

    print("ceList Data ${ceList.length}");
    //ceList = await SharedPrefUtils.getStringList('ceList') ?? [];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
          return Scaffold(
            backgroundColor: AppColor.whiteColor,
            body: Center(
              child: Container(
                height: size.height * 0.45,
                width: size.width * 0.5,
                alignment: Alignment.center,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(width: 0.5, color: AppColor.blackColor)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Channel Executive Activity Report",
                      style: GoogleFonts.lato(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: AppColor.redDarkColor,
                      ),
                    ),
                    SizedBox(
                      height: 18,
                    ),
                    topDateTimeRow(),
                    // SizedBox(height: 30,),
                    // buttonDropDownRow(),
                    SizedBox(
                      height: 30,
                    ),
                    buttonRow()
                  ],
                ),
              ),
            ),
          );
        });
  }

  Widget buttonRow() {
    var size = MediaQuery.of(context).size;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        viewButton(
            'Download Audit Report', downLoadAuditReport, isAuditDownloaded),
        SizedBox(width: size.width * 0.015),
        viewButton("Download Summary Report", downLoadSummaryReport,
            isSummaryDownloaded)
      ],
    );
  }

  Widget dropDownWidget() {
    var size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width * 0.133,
      height: size.height * 0.06,
      child: InputDecorator(
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          enabled: true,
          labelStyle: GoogleFonts.lato(
            textStyle: const TextStyle(
                fontSize: 12.5, fontWeight: AppSize.fw500, color: Colors.red),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
                  const BorderSide(width: 5, color: AppColor.blackColor)),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide:
                  const BorderSide(width: 5, color: AppColor.blackColor)),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            //padding: const EdgeInsets.symmetric(horizontal: 14,vertical: 4),
            value: valueData,
            isDense: true,
            hint: const Text(
              "Select Channel Executive",
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: AppSize.fw500,
              ),
            ),
            onChanged: (data) {
              setState(() {
                valueData = data ?? "";
              });
            },
            items: ceList.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item.toString(),
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: AppSize.fw500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget selectCeWidget() {
    var size = MediaQuery.of(context).size;
    return Container(
      width: size.width * 0.14,
      height: size.height * 0.07,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: AppColor.blackColor, width: 0.5)),
      child: Text(
        valueData ?? "Select Ce",
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget topDateTimeRow() {
    var size = MediaQuery.of(context).size;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Date From"),
            SizedBox(
              height: 5,
            ),
            dateTimePicketWidget(
                (selectedStartDate == null || selectedStartTime == null)
                    ? "Select start date"
                    : '${selectedStartDate!.day}/${selectedStartDate!.month}/${selectedStartDate!.year}  ${selectedStartTime!.format(context)}',
                selectedStartDate,
                selectedStartTime,
                true),
          ],
        ),
        SizedBox(
          width: size.width * 0.015,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("To"),
            SizedBox(
              height: 5,
            ),
            dateTimePicketWidget(
                (selectedEndDate == null || selectedEndTime == null)
                    ? "Select end date"
                    : '${selectedEndDate!.day}/${selectedEndDate!.month}/${selectedEndDate!.year}  ${selectedEndTime!.format(context)}',
                selectedEndDate,
                selectedEndTime,
                false),
          ],
        ),
        SizedBox(
          width: size.width * 0.015,
        ),
        dropDownWidget(),
      ],
    );
  }

  Widget buttonDropDownRow() {
    return SizedBox(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          dropDownWidget(),
          SizedBox(
            width: 50,
          ),
          selectCeWidget()
        ],
      ),
    );
  }

  Widget viewButton(String headerText, VoidCallback onTap, bool isLoaded) {
    var size = MediaQuery.of(context).size;
    return isLoaded
        ? Container(
            width: size.width * 0.140,
            height: size.height * 0.06,
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.06),
            alignment: Alignment.center,
            child: const SmallCircularLoader())
        : InkWell(
            onTap: isStartDateTimeSelected()
                ? () {
                    onTap();
                  }
                : null,
            child: Container(
              width: size.width * 0.140,
              height: size.height * 0.06,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: isStartDateTimeSelected()
                      ? AppColor.redDarkColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: AppColor.blackColor, width: 0.5)),
              child: Text(
                headerText,
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                    fontWeight: FontWeight.w500,
                    color: isStartDateTimeSelected()
                        ? AppColor.whiteColor
                        : AppColor.blackColor,
                    fontSize: 12.5.sp),
              ),
            ),
          );
  }

  Widget dateTimePicketWidget(String dateHeaderText, DateTime? selectedDate,
      TimeOfDay? selectedTime, bool isStartDate) {
    var size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () => isStartDate
          ? _selectStartDateTime(context)
          : _selectEndDateTime(context),
      child: Container(
        width: size.width * 0.13,
        height: size.height * 0.06,
        alignment: Alignment.center,
        // padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 30),
        decoration: BoxDecoration(
            color: AppColor.whiteColor,
            border: Border.all(width: 0.5, color: AppColor.blackColor),
            borderRadius: BorderRadius.circular(8)),
        child:
            Text(pickedDate == null ? dateHeaderText : pickedDate.toString()),
      ),
    );
  }
}
