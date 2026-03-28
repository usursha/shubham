import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class SiteVisitSurveyScreen extends StatefulWidget {
  const SiteVisitSurveyScreen({super.key});

  @override
  State<SiteVisitSurveyScreen> createState() => _SiteVisitSurveyScreenState();
}

class _SiteVisitSurveyScreenState extends State<SiteVisitSurveyScreen> {
  bool showDetails = true;

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0XFFF2F2F2),
        appBar: AppBar(
          centerTitle: true,
          title: Column(
            children: [
              Text(
                'Survey',
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    fontSize: 17,
                    fontWeight: AppSize.fw600,
                    color: Color(0XFF2D2D2D),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              color: Color(0XFFF2F2F2),
              child: Padding(
                padding: const EdgeInsets.only(left: 17, right: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10,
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
                          padding: const EdgeInsets.only(
                              left: 20, right: 20, top: 20),
                          child: Column(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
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
                                  getSubtitleRow('Ticket No.:', 'TCKT-001'),
                                  SizedBox(
                                    height: 4,
                                  ),
                                  getSubtitleRow('MTD Uptime:', '98%'),
                                  SizedBox(
                                    height: 4,
                                  ),
                                  getSubtitleRow(
                                      'Last Visited:', '15 Feb 24, 2:03 PM'),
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

                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Total:',
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: AppSize.fw400,
                                    color: Color(0XFF737373),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 2,
                              ),
                              Text(
                                '3',
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: AppSize.fw600,
                                    color: Color(0XFF2D2D2D),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Pending:',
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw400,
                                  color: Color(0XFF737373),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Text(
                              '1',
                              style: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFDB9100),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 5.0,
                            spreadRadius: 1,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(10),
                                      bottomRight: Radius.circular(10)),
                                  color: Colors.white),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 14, bottom: 10, top: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Survey Title#1',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: AppSize.fw600,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppSize.fw400,
                                          color: Color(0XFF737373),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.access_time_rounded,
                                          color: Color(0XFFDB9100),
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Last Saved:',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFF737373),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 2,
                                        ),
                                        Text(
                                          '06 Feb 2024, 09:47 AM',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw600,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFDB9100),
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: Colors.grey,
                            blurRadius: 5.0,
                            spreadRadius: 1,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 8,
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(10),
                                      bottomRight: Radius.circular(10)),
                                  color: Colors.white),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 14, bottom: 10, top: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Survey Title#1',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: AppSize.fw600,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppSize.fw400,
                                          color: Color(0XFF737373),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.access_time_rounded,
                                          color: Color(0XFFDB9100),
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Last Saved:',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw400,
                                              color: Color(0XFF737373),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 2,
                                        ),
                                        Text(
                                          '06 Feb 2024, 09:47 AM',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw600,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () {
                        // Navigator.of(context).push(MaterialPageRoute(
                        //     builder: (context) =>
                        //         const SiteVisitSurveyScreen()));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFDB9100),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: Colors.grey,
                              blurRadius: 5.0,
                              spreadRadius: 1,
                              offset: Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                            ),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(10),
                                        bottomRight: Radius.circular(10)),
                                    color: Colors.white),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 14, bottom: 10, top: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Survey Title#1',
                                        style: GoogleFonts.lato(
                                          textStyle: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: AppSize.fw600,
                                            color: Color(0XFF2D2D2D),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                                        style: GoogleFonts.lato(
                                          textStyle: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: AppSize.fw400,
                                            color: Color(0XFF737373),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.hourglass_top,
                                            color: Color(0XFF737373),
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text(
                                            'Pending',
                                            style: GoogleFonts.lato(
                                              textStyle: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: AppSize.fw400,
                                                color: Color(0XFF737373),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),

                    SizedBox(
                      height: 30,
                    )

                    //bottom padding
                  ],
                ),
              ),
            ),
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
