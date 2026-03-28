import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_hpy_matrix_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_vendor_matrix_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_site_visit/site_visit_survey_screen.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class UpdateTicketSiteVisitScreen extends ConsumerStatefulWidget {
  const UpdateTicketSiteVisitScreen({super.key});

  @override
  ConsumerState<UpdateTicketSiteVisitScreen> createState() =>
      _UpdateTicketSiteVisitScreenState();
}

class _UpdateTicketSiteVisitScreenState
    extends ConsumerState<UpdateTicketSiteVisitScreen> {
  bool showDetails = true;
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return Scaffold(
        backgroundColor: Color(0XFFF2F2F2),
        appBar: AppBar(
          centerTitle: true,
          title: Column(
            children: [
              Text(
                '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTicketNumber, 'Ticket Number')}',
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: AppSize.fw500,
                    color: Color(0XFFB3B3B3),
                  ),
                ),
              ),
              GestureDetector(
                onLongPress: () async
                {
                  await Clipboard.setData(ClipboardData(text: 'TCKT-001'));
                },
                child: Text(
                  'TCKT-001',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.question_mark_sharp,
                  size: 20,
                ))
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: AppVersionWidget(),
              ),
              SizedBox(
                height: 7,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    color: Color(0XFFF2F2F2),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 17, right: 17),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Card(
                            elevation: 4,
                            shadowColor: Colors.black,
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(15),
                                  ),
                                  color: Colors.white),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 20, right: 20, top: 20),
                                child: Column(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        getTitle('ATM Details'),
                                        SizedBox(
                                          height: 4,
                                        ),
                                        getSubtitleRow('Address:',
                                            '45, Krishna Nagar, Sector 22, Noida, Uttar Pradesh, India'),
                                        SizedBox(
                                          height: 4,
                                        ),
                                        getSubtitleRow(
                                            'Ticket No.:', 'TCKT-001'),
                                        SizedBox(
                                          height: 4,
                                        ),
                                        getSubtitleRow('MTD Uptime:', '98%'),
                                        SizedBox(
                                          height: 4,
                                        ),
                                        getSubtitleRow('Last Visited:',
                                            '15 Feb 24, 2:03 PM'),
                                        SizedBox(
                                          height: 15,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Card(
                            elevation: 4,
                            shadowColor: Colors.black,
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(15),
                                  ),
                                  color: Colors.white),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 4, bottom: 4),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image(
                                      image: Svg(
                                        'assets/images/login/support_user.svg',
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Need help?',
                                              style: GoogleFonts.lato(
                                                textStyle: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: AppSize.fw600,
                                                  color: Color(0XFF2D2D2D),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            Text(
                                              'Start conversation with our agent.',
                                              style: GoogleFonts.lato(
                                                textStyle: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: AppSize.fw400,
                                                  color: Color(0XFF737373),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 7,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    height: 38,
                                                    child: OutlinedButton(
                                                      child: Text('HPY Matrix'),
                                                      style: OutlinedButton
                                                          .styleFrom(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(0),
                                                              side: BorderSide(
                                                                width: 1.0,
                                                                color: Color(
                                                                    0XFFFF0026),
                                                                style:
                                                                    BorderStyle
                                                                        .solid,
                                                              ),
                                                              foregroundColor:
                                                                  Color(
                                                                      0XFFFF0026),
                                                              textStyle:
                                                                  GoogleFonts
                                                                      .lato(
                                                                textStyle:
                                                                    const TextStyle(
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      AppSize
                                                                          .fw600,
                                                                ),
                                                              ),
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius.all(
                                                                          Radius.circular(
                                                                              10)))),
                                                      onPressed: () {
                                                        Navigator.of(context).push(
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        const UpdateTicketHypMatrixScreen()));
                                                      },
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 7,
                                                ),
                                                Expanded(
                                                  child: Container(
                                                    height: 38,
                                                    child: OutlinedButton(
                                                      child:
                                                          Text('Vendor Matrix'),
                                                      style: OutlinedButton
                                                          .styleFrom(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(0),
                                                              side: BorderSide(
                                                                width: 1.0,
                                                                color: Color(
                                                                    0XFFFF0026),
                                                                style:
                                                                    BorderStyle
                                                                        .solid,
                                                              ),
                                                              foregroundColor:
                                                                  Color(
                                                                      0XFFFF0026),
                                                              textStyle:
                                                                  GoogleFonts
                                                                      .lato(
                                                                textStyle:
                                                                    const TextStyle(
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      AppSize
                                                                          .fw600,
                                                                ),
                                                              ),
                                                              shape: RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius.all(
                                                                          Radius.circular(
                                                                              10)))),
                                                      onPressed: () {
                                                        Navigator.of(context).push(
                                                            MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        const UpdateTicketVendorMatrixScreen()));
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),

                          Container(
                            // color: Colors.red,
                            child: ListView(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              children: [PaginatedDataTableWidget()],
                            ),
                          ),

                          SizedBox(
                            height: 20,
                          ),

                          Card(
                            elevation: 4,
                            shadowColor: Colors.black,
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(15),
                                  ),
                                  color: Colors.white),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Provide ETA For Above Resolution',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 15),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Date: ',
                                              style: GoogleFonts.lato(
                                                textStyle: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color(0XFF737373),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Container(
                                              height: 40,
                                              child: TextField(
                                                onTap: () {

                                                  showDatePicker(
                                                    context: context,
                                                    initialDate: _selectedDate,
                                                    firstDate: DateTime(2021),
                                                    lastDate: DateTime(2025),
                                                  ).then((pickedDate) {
                                                    if (pickedDate != null)
                                                      setState(() {
                                                        _selectedDate =
                                                            pickedDate;
                                                        DateFormat dateFormat =
                                                            DateFormat(
                                                                "yyyy-MM-dd");

                                                        String string =
                                                            dateFormat.format(
                                                                pickedDate);
                                                      });
                                                  });
                                                },
                                                textAlign: TextAlign.start,
                                                readOnly: true,
                                                keyboardType:
                                                    TextInputType.text,
                                                decoration: InputDecoration(
                                                  hintText:
                                                      '${_selectedDate.toString().substring(0, 10)}',
                                                  hintStyle:
                                                      TextStyle(fontSize: 16),
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    borderSide: BorderSide(
                                                        width: 1,
                                                        style: BorderStyle.none,
                                                        color: Colors.grey),
                                                  ),
                                                  suffixIcon: Icon(
                                                      Icons.calendar_month),
                                                  contentPadding:
                                                      EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Resolved By: ',
                                              style: GoogleFonts.lato(
                                                textStyle: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color(0XFF737373),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Container(
                                              height: 40,
                                              child: TextField(
                                                onTap: () {
                                                  showTimePicker(
                                                    context: context,
                                                    initialTime: _selectedTime,
                                                  ).then((pickedTime) {
                                                    if (pickedTime != null)
                                                      setState(() {
                                                        _selectedTime =
                                                            pickedTime;
                                                      });
                                                  });
                                                },
                                                textAlign: TextAlign.start,
                                                readOnly: true,
                                                keyboardType:
                                                    TextInputType.text,
                                                decoration: InputDecoration(
                                                  hintText:
                                                      '${_selectedTime.format(context)}',
                                                  hintStyle:
                                                      TextStyle(fontSize: 16),
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    borderSide: BorderSide(
                                                        width: 1,
                                                        style: BorderStyle.none,
                                                        color: Colors.grey),
                                                  ),
                                                  suffixIcon: Icon(
                                                      Icons.calendar_month),
                                                  contentPadding:
                                                      EdgeInsets.only(
                                                    left: 10,
                                                    right: 10,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        )),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          SizedBox(
                            height: 10,
                          )

                          //bottom padding
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 17, right: 17),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        child: Text(
                          'Survey',
                        ),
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
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  const SiteVisitSurveyScreen()));
                        },
                      ),
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor:
                                AppColor.redColor, // Background color
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)))),
                        onPressed: () async {},
                        child: const Text(
                          'Submit',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: AppSize.fw600,
                            color: AppColor.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              )
            ],
          ),
        ));
  }

  Widget getTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 17,
          fontWeight: AppSize.fw600,
          color: Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  Widget getSubtitleRow(String key, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: Text(
            key,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: AppSize.fw400,
                color: Color(0XFF737373),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            value,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PaginatedDataTableWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 4,
      shadowColor: Colors.black,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            color: Colors.white),
        child: PaginatedDataTable(
          rowsPerPage: 5,
          horizontalMargin: 10,
          columnSpacing: 30,
          showEmptyRows: true,
          showCheckboxColumn: true,
          headingRowColor: MaterialStateProperty.resolveWith<Color>(
              (Set<MaterialState> states) {
            return Color(0XFFFFEBEE); // Setting row color to red
          }),

          // arrowHeadColor: Colors.blue,
          columns: [
            DataColumn(label: getRow('Category')),
            DataColumn(label: getRow('Last Month')),
            DataColumn(label: getRow('Current Month')),
          ],
          source: _DataSource(),
        ),
      ),
    );
  }

  Widget getRow(String name) {
    return Text(
      name,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: AppSize.fw600,
          color: AppColor.blackColor,
        ),
      ),
    );
  }
}

class _DataSource extends DataTableSource {
  final List<Map<String, dynamic>> _data = [
    {'name': 'Uptime', 'age': '90%', 'role': '85%'},
    {'name': 'Transaction\nCategory', 'age': 'DIP', 'role': 'DIP'},
    {'name': 'Count of FLM', 'age': '14', 'role': '5'},
    {'name': 'Eve', 'age': 40, 'role': 'Director'},
    {'name': 'Charlie', 'age': 28, 'role': 'Engineer'},
    {'name': 'Diana', 'age': 33, 'role': 'Analyst'},
    {'name': 'Frank', 'age': 45, 'role': 'Consultant'},
    {'name': 'Grace', 'age': 31, 'role': 'Architect'},
  ];

  @override
  DataRow getRow(int index) {
    final Map<String, dynamic> row = _data[index];
    return DataRow.byIndex(
      index: index,
      cells: [
        DataCell(Text(row['name'].toString(),
            style: TextStyle(
                color: Color(0XFF737373),
                fontSize: 15,
                fontWeight: AppSize.fw400))),
        DataCell(
            Text(row['age'].toString(), style: TextStyle(color: Colors.red))),
        DataCell(Text(row['role'].toString(),
            style: TextStyle(
                color: Color(0XFF737373),
                fontSize: 15,
                fontWeight: AppSize.fw400))),
      ],
    );
  }

  @override
  int get rowCount => _data.length;

  @override
  bool get isRowCountApproximate => false;

  @override
  int get selectedRowCount => 0;
}
