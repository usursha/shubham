import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';

class IndexOfTemporarilyMappedCeScreen extends ConsumerStatefulWidget {
  const IndexOfTemporarilyMappedCeScreen({super.key});

  @override
  _IndexOfTemporarilyMappedCeScreenState createState() =>
      _IndexOfTemporarilyMappedCeScreenState();
}

class _IndexOfTemporarilyMappedCeScreenState
    extends ConsumerState<IndexOfTemporarilyMappedCeScreen> {
  final List<BankData> _bankDataList = [
    BankData(
        'Mr. Rahul Mathur',
        '4598 ',
        'Mr. Suresh Sharma',
        '6954',
        'South Mumbai',
        'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More'),
    BankData(
        'Mr. Rahul Mathur',
        '4598 ',
        'Mr. Suresh Sharma',
        '6954',
        'South Mumbai',
        'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More'),
    BankData(
        'Mr. Rahul Mathur',
        '4598 ',
        'Mr. Suresh Sharma',
        '6954',
        'South Mumbai',
        'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More'),

    BankData(
        'Mr. Rahul Mathur',
        '4598 ',
        'Mr. Suresh Sharma',
        '6954',
        'South Mumbai',
        'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More'),

    BankData(
        'Mr. Rahul Mathur',
        '4598 ',
        'Mr. Suresh Sharma',
        '6954',
        'South Mumbai',
        'A1AC0010, 1AH01000, T1BH11229,A1AC0010, 1AH01000, + 4 More'),
    // Add more data rows as needed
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
                    "Total Temporarily Mapped CE: ",
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                  Text(
                    "10",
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
                        horizontalMargin: 30,
                        columnSpacing: 50,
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
                        showCheckboxColumn: true,
                        checkboxHorizontalMargin: 20,

                        columns: [
                          DataColumn(
                              label:
                                  getHeaderText('Name of Channel Executive')),
                          DataColumn(label: getHeaderText('Employee Code')),
                          DataColumn(
                              label: getHeaderText(
                                  'Name of Temp. Channel Executive')),
                          DataColumn(label: getHeaderText('Employee Code')),
                          DataColumn(label: getHeaderText('Circle/Area')),
                          DataColumn(label: getHeaderText('Site Address')),
                          DataColumn(label: getHeaderText('')),
                        ],
                        // onSelectAll: (isSelected) {},
                        rows: _bankDataList.map((data) {
                          return DataRow(
                            color: MaterialStateProperty.all(Colors.white),
                            cells: [
                              DataCell(Text(data.nameOfChannelExecutive)),
                              DataCell(Text(data.employeeCode)),
                              DataCell(Text(data.nameOfTempChannelExecutive)),
                              DataCell(Text(data.employeeCodeTemp)),
                              DataCell(Text(data.circleArea)),
                              DataCell(Text(data.siteAddress)),
                              DataCell(
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                        width: 1.0,
                                        color: Color(0XFFFF0026),
                                        style: BorderStyle.solid,
                                      ),
                                      foregroundColor: const Color(0XFFFF0026),
                                      textStyle: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: AppSize.fw600,
                                          color: Color(0XFF2D2D2D),
                                        ),
                                      ),
                                      shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(10)))),
                                  onPressed: () {
                                    DialogUtils.showCustomDialog(context,
                                        iconName: "green_tick",
                                        title: "Success!",
                                        subtitle:
                                            "Temporarily mapping of Channel Executive “Mr. Rahul Mathur” has been successfully reset.",
                                        buttonName: "Okay",
                                        showHome: false,
                                        onPressedHome: () {}, onPressed: () {
                                      Navigator.pop(context);
                                    });
                                  },
                                  child: const Text('Reset Mapping'),
                                ),
                              ),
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
  String nameOfTempChannelExecutive;
  String employeeCodeTemp;
  String circleArea;

  String siteAddress;

  BankData(
      this.nameOfChannelExecutive,
      this.employeeCode,
      this.nameOfTempChannelExecutive,
      this.employeeCodeTemp,
      this.circleArea,
      this.siteAddress);
}
