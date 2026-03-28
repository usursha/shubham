import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';

class TemporarilyCeManuallyMappingScreen extends StatefulWidget {
  const TemporarilyCeManuallyMappingScreen({super.key});

  @override
  State<TemporarilyCeManuallyMappingScreen> createState() =>
      _TemporarilyCeManuallyMappingScreenState();
}

class _TemporarilyCeManuallyMappingScreenState
    extends State<TemporarilyCeManuallyMappingScreen> {
  final List<BankData> _bankDataList = [
    BankData('Axis Bank', 'A1AC0010 ', 'Taj mahal hotel', 'Mumbai',
        'Maharashtra', '', '', '', '', '', ''),
    BankData('Axis Bank', 'A1AC0010 ', 'Taj mahal hotel', 'Mumbai',
        'Maharashtra', '', '', '', '', '', ''),
    BankData('Axis Bank', 'A1AC0010 ', 'Taj mahal hotel', 'Mumbai',
        'Maharashtra', '', '', '', '', '', ''),
    // Add more data rows as needed
  ];

  String? _selectedChannelExecutive;

  final List<String> _channelExecutives = [
    'Channel Executive 1',
    'Channel Executive 2',
    'Channel Executive 3',
    // Add more channel executives as needed
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF2F2F2),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 3.0,
                                offset: const Offset(0.0, 1.0)),
                          ],
                          borderRadius: const BorderRadius.all(
                            Radius.circular(100),
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 13,
                          ),
                        )),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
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
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(children: [
                    getTitleCard('Temporary Mapping change for:', 'Ram Mathur'),
                    getTitleCard(
                        'Date Range (From - To):', '13/03/2024 to 18/03/2024'),
                    getTitleCard('Re-assign Mode:', 'Manually Assign'),
                    getTitleCard('Circle/Area :', 'South Mumbai'),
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
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)))),
                      onPressed: () {
                        // Navigator.of(context).push(
                        //   MaterialPageRoute(builder: (context) => const NewScreen()));
                      },
                      child: const Text('Modify'),
                    ),
                  ]),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "Assign Temporary assignee for Mr. Rahul Mathur ",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: AppSize.fw600,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                        Text(
                          "Assign temporary CEs from relevant options.",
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
                  Row(
                    children: [
                      Text(
                        "Number of ATM:",
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFF2D2D2D),
                          ),
                        ),
                      ),
                      Text(
                        "70",
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: AppSize.fw600,
                            color: Color(0XFFFF0026),
                          ),
                        ),
                      ),
                    ],
                  ),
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
                  children: [
                    // Container(height: 10,color: Color(0XFFD9D9D9),),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor:
                            MaterialStateProperty.all(Color(0XFFD9D9D9)),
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
                        columns: [
                          DataColumn(label: getHeaderText('Bank Name')),
                          DataColumn(label: getHeaderText('ATM ID')),
                          DataColumn(label: getHeaderText('Site Name')),
                          DataColumn(label: getHeaderText('City')),
                          DataColumn(label: getHeaderText('State')),
                          DataColumn(
                              label: getHeaderText(
                                  'Name of Temp.\nChannel Executive')),
                          DataColumn(label: getHeaderText('Employee\nCode')),
                          DataColumn(
                              label: getHeaderText('Assigned\nNo. of ATM')),
                          DataColumn(label: getHeaderText('Circle/Area')),
                          DataColumn(label: getHeaderText('Base\nLocation')),
                          DataColumn(
                              label: getHeaderText('Distance\nfrom Base')),
                        ],
                        onSelectAll: (isSelected) {},
                        rows: _bankDataList.map((data) {
                          return DataRow(
                            color: MaterialStateProperty.all(Colors.white),
                            cells: [
                              DataCell(Text(data.bankName)),
                              DataCell(Text(data.atmId)),
                              DataCell(Text(data.siteName)),
                              DataCell(Text(data.City)),
                              DataCell(Text(data.State)),
                              DataCell(
                                Container(
                                  height: 30,
                                  width: 250,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(7.0),
                                      border: Border.all(color: Colors.grey)),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButtonFormField<String>(
                                      icon:
                                          const Icon(Icons.keyboard_arrow_down),
                                      isExpanded: true,
                                      value: _selectedChannelExecutive,
                                      onChanged: (value) {
                                        // _selectedChannelExecutive = value;

                                        data.nameOfTempChannelExecutive =
                                            value!;
                                        // Logic to update other fields based on dropdown value
                                        // For example, update Channel Executive based on the selected Name of Temp.
                                        // You can replace this with your actual logic.
                                        // data.channelExecutive =
                                        //     'Updated Executive for $value';

                                        data.employeeCode = '6954';
                                        data.assignedNoOfATM = '70';
                                        data.circleArea = 'South Mumbai';
                                        data.baseLocation = 'Goregaon West';
                                        data.distanceFromBaseLocation = '12';

                                        setState(() {});
                                      },
                                      items: _channelExecutives
                                          .map((channelExecutive) {
                                        return DropdownMenuItem<String>(
                                          value: channelExecutive,
                                          child: Text(channelExecutive),
                                        );
                                      }).toList(),
                                      decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          hintText: "Select Channel Executive",
                                          contentPadding: EdgeInsets.only(
                                              left: 15,
                                              right: 15,
                                              top: -4,
                                              bottom: 15)),
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(Text(data.employeeCode)),
                              DataCell(Text(data.assignedNoOfATM)),
                              DataCell(Text(data.circleArea)),
                              DataCell(Text(data.baseLocation)),
                              DataCell(Text(data.distanceFromBaseLocation)),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                    Divider(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'CE Tagged: ',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                Text(
                                  '0',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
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
                                  // Navigator.of(context).push(
                                  //   MaterialPageRoute(builder: (context) => const NewScreen()));
                                },
                                child: const Text('Reset'),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                      width: 1.0,
                                      color: Color(0XFFFF0026),
                                      style: BorderStyle.solid,
                                    ),
                                    foregroundColor: Colors.white,
                                    backgroundColor: const Color(0XFFFF0026),
                                    textStyle: GoogleFonts.lato(
                                      textStyle: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: AppSize.fw600,
                                        color: Color(0XFF2D2D2D),
                                      ),
                                    ),
                                    shape: const RoundedRectangleBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10)))),
                                onPressed: () {},
                                child: const Text('Assign'),
                              ),
                            ],
                          ),
                        ],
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

  Widget getTitleCard(String title, String subtitle) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: AppSize.fw400,
                color: Color(0XFF4D4D4D),
              ),
            ),
          ),
          Text(
            subtitle,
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
}

class BankData {
  String bankName;
  String atmId;
  String siteName;
  String City;
  String State;
  String nameOfTempChannelExecutive;
  String employeeCode;
  String assignedNoOfATM;
  String circleArea;
  String baseLocation;
  String distanceFromBaseLocation;

  BankData(
      this.bankName,
      this.atmId,
      this.siteName,
      this.City,
      this.State,
      this.nameOfTempChannelExecutive,
      this.employeeCode,
      this.assignedNoOfATM,
      this.circleArea,
      this.baseLocation,
      this.distanceFromBaseLocation);
}
