import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/ce_details_screen.dart';

class IndexOfCeScreen extends ConsumerStatefulWidget {
  const IndexOfCeScreen({super.key});

  @override
  _IndexOfCeScreenState createState() => _IndexOfCeScreenState();
}

class _IndexOfCeScreenState extends ConsumerState<IndexOfCeScreen> {
  final List<BankData> _bankDataList = [
    BankData(
      'Mr. Rahul Mathur',
      '4598 ',
      'South Mumbai',
      'Maharashtra',
      '60',
      'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More',
      '96%',
      '2/60',
      '60%',
      '80%',
      '80/100',
    ),
    BankData(
      'Mr. Rahul Mathur',
      '4598 ',
      'South Mumbai',
      'Maharashtra',
      '60',
      'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More',
      '96%',
      '2/60',
      '60%',
      '80%',
      '80/100',
    ),
    BankData(
      'Mr. Rahul Mathur',
      '4598 ',
      'South Mumbai',
      'Maharashtra',
      '60',
      'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More',
      '96%',
      '2/60',
      '60%',
      '80%',
      '80/100',
    ),
    BankData(
      'Mr. Rahul Mathur',
      '4598 ',
      'South Mumbai',
      'Maharashtra',
      '60',
      'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More',
      '96%',
      '2/60',
      '60%',
      '80%',
      '80/100',
    ),
    BankData(
      'Mr. Rahul Mathur',
      '4598 ',
      'South Mumbai',
      'Maharashtra',
      '60',
      'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More',
      '96%',
      '2/60',
      '60%',
      '80%',
      '80/100',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Initiate a Temporarily Channel Executive mapping",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: AppSize.fw600,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                        Text(
                          "",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: AppSize.fw400,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "Number of CEs: ",
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                  Text(
                    "20",
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFFFF0026),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        getCustomecard('sort', 'Sort by'),
                        const SizedBox(width: 10),
                        getCustomecard('filter', 'Filter'),
                        const SizedBox(width: 10),
                        getCustomecard(
                            'search', 'Search by CE Name, ATM ID, Location'),
                      ],
                    ),
                  ),
                  TextButton(
                      child: const Text(
                        'Initiate a Temporarily CE mapping',
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0XFFFF0026),
                            fontSize: 16,
                            fontWeight: AppSize.fw600,
                            color: Color(0XFFFF0026)),
                      ),
                      onPressed: () {
                        ref.watch(sideBarController).openIndex = 3;

                        ref.watch(sideBarController).expOpen = 3;
                        ref.watch(sideBarController).showMenu = false;
                        ref.watch(sideBarController).notifyListeners();
                      }),
                  TextButton(
                      child: const Text(
                        'Initiate a CE mapping',
                        style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: Color(0XFFFF0026),
                            fontSize: 16,
                            fontWeight: AppSize.fw600,
                            color: Color(0XFFFF0026)),
                      ),
                      onPressed: () {
                        ref.watch(sideBarController).openIndex = 2;

                        ref.watch(sideBarController).expOpen = 2;
                        ref.watch(sideBarController).showMenu = false;
                        ref.watch(sideBarController).notifyListeners();
                      })
                ],
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 3.0,
                        offset: const Offset(0.0, 1.0)),
                  ],
                  borderRadius: const BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Container(height: 10,color: Color(0XFFD9D9D9),),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor:
                            MaterialStateProperty.all(Color(0XFFD9D9D9)),
                        // horizontalMargin: 30,
                        // columnSpacing: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 3.0,
                                offset: const Offset(0.0, 1.0)),
                          ],
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                        ),
                        showCheckboxColumn: false,

                        columns: [
                          DataColumn(
                              label:
                                  getHeaderText('Name of Channel Executive')),
                          DataColumn(label: getHeaderText('Employee Code')),
                          DataColumn(label: getHeaderText('Circle/Area')),
                          DataColumn(label: getHeaderText('State')),
                          DataColumn(
                              label: getHeaderText('Assigned No. of ATM')),
                          DataColumn(label: getHeaderText('ATM Assigned IDs')),
                          DataColumn(label: getHeaderText('Uptime Trend')),
                          DataColumn(label: getHeaderText('Down Machines')),
                          DataColumn(
                              label: getHeaderText('MTD Txn. Performance')),
                          DataColumn(label: getHeaderText('Current Uptime')),
                          DataColumn(
                              label: getHeaderText('Sampati Actual Vs Target')),
                        ],
                        // onSelectAll: (isSelected) {},
                        rows: _bankDataList.map((data) {
                          return DataRow(
                            color: MaterialStateProperty.all(Colors.white),
                            onSelectChanged: (selected) {
                              if (selected!) {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => CeDetailsScreen()));
                                print('row-selected: ${data.assignedNoOfATM}');
                              }
                              print('row 1 pressed');
                            },
                            cells: [
                              DataCell(Text(data.nameOfChannelExecutive)),
                              DataCell(Text(data.employeeCode)),
                              DataCell(Text(data.circleArea)),
                              DataCell(Text(data.state)),
                              DataCell(Text(data.assignedNoOfATM)),
                              DataCell(Text(data.atmAssignedIDs)),
                              DataCell(Text(
                                data.uptimeTrend,
                                style: TextStyle(color: Colors.green),
                              )),
                              DataCell(Text(data.downMachines)),
                              DataCell(Text(
                                data.mtdTxnPerformance,
                                style: TextStyle(color: Colors.red),
                              )),
                              DataCell(Text(
                                data.currentUptime,
                                style: TextStyle(color: Colors.green),
                              )),
                              DataCell(Text(data.sampatiActualVsTarget)),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget getHeaderText(String title) {
    return Text(
      title,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: AppSize.fw600,
          color: Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  Widget getCustomecard(String icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 3.0,
              offset: const Offset(0.0, 1.0)),
        ],
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 4, left: 10, right: 10),
        child: Row(
          children: [
            Image(
              // width: 32,
              // height: 32,
              image: Svg('assets/images/$icon.svg'),
            ),
            const SizedBox(width: 5),
            Text(
              title,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: AppSize.fw600,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BankData {
  String nameOfChannelExecutive;
  String employeeCode;
  String circleArea;

  String state;

  String assignedNoOfATM;

  String atmAssignedIDs;

  String uptimeTrend;
  String downMachines;

  String mtdTxnPerformance;

  String currentUptime;

  String sampatiActualVsTarget;

  BankData(
      this.nameOfChannelExecutive,
      this.employeeCode,
      this.circleArea,
      this.state,
      this.assignedNoOfATM,
      this.atmAssignedIDs,
      this.uptimeTrend,
      this.downMachines,
      this.mtdTxnPerformance,
      this.currentUptime,
      this.sampatiActualVsTarget);
}
