import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/View/CM/View/Screens/Index_Of_Ce/Widgets/Temporarily_Ce_Mapping_Widgets/temporarily_ce_auto_mapping_screen.dart';
import 'package:ops360/View/CM/View/Screens/Index_Of_Ce/Widgets/Temporarily_Ce_Mapping_Widgets/temporarily_ce_manually_mapping_screen.dart';
import 'package:ops360/View/CM/View/Screens/Index_Of_Ce/Widgets/Temporarily_Ce_Mapping_Widgets/temporarily_ce_secondary_mapping_screen.dart';

class InitiateTemporarilyCeMappingScreen extends StatefulWidget {
  const InitiateTemporarilyCeMappingScreen({super.key});

  @override
  State<InitiateTemporarilyCeMappingScreen> createState() =>
      _InitiateTemporarilyCeMappingScreenState();
}

class _InitiateTemporarilyCeMappingScreenState
    extends State<InitiateTemporarilyCeMappingScreen> {
  String? _selectedChannelExecutive;
  String? _selectedATM;

  final List<String> _channelExecutives = [
    'Channel Executive 1',
    'Channel Executive 2',
    'Channel Executive 3',
    // Add more channel executives as needed
  ];

  final List<String> _atmList = [
    'Auto Assign',
    'Manually Assign',
    'Secondary Mapped Channel Executive',
    // Add more ATMs as needed
  ];

  DateTime _selectedDate = DateTime.now();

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
              const SizedBox(
                height: 20,
              ),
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
                width: 722,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Temporary Mapping change for:',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Container(
                            height: 50.0,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7.0),
                                border: Border.all(color: Colors.grey)),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButtonFormField<String>(
                                icon: const Icon(Icons.keyboard_arrow_down),
                                isExpanded: true,
                                value: _selectedChannelExecutive,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedChannelExecutive = value;
                                  });
                                },
                                items:
                                    _channelExecutives.map((channelExecutive) {
                                  return DropdownMenuItem<String>(
                                    value: channelExecutive,
                                    child: Text(channelExecutive),
                                  );
                                }).toList(),
                                decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    labelText: "Select Channel Executive",
                                    contentPadding: EdgeInsets.only(
                                        left: 15,
                                        right: 15,
                                        // top: 8,
                                        bottom: 8)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Date Range (From - To):',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Container(
                                  height: 50,
                                  child: TextField(
                                    onTap: () {
                                      showDatePicker(
                                        context: context,
                                        initialDate: _selectedDate,
                                        firstDate: DateTime(2021),
                                        lastDate: DateTime(2025),
                                      ).then((pickedDate) {
                                        if (pickedDate != null) {
                                          setState(() {
                                            _selectedDate = pickedDate;
                                            DateFormat dateFormat =
                                                DateFormat("yyyy-MM-dd");

                                            String string =
                                                dateFormat.format(pickedDate);
                                          });
                                        }
                                      });
                                    },
                                    textAlign: TextAlign.start,
                                    readOnly: true,
                                    keyboardType: TextInputType.text,
                                    decoration: InputDecoration(
                                      hintText: _selectedDate
                                          .toString()
                                          .substring(0, 10),
                                      hintStyle: const TextStyle(fontSize: 16),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            width: 1,
                                            style: BorderStyle.none,
                                            color: Colors.grey),
                                      ),
                                      suffixIcon:
                                          const Icon(Icons.calendar_month),
                                      contentPadding: const EdgeInsets.only(
                                        left: 10,
                                        right: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  '',
                                  style: GoogleFonts.lato(
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Container(
                                  height: 50,
                                  child: TextField(
                                    onTap: () {
                                      showDatePicker(
                                        context: context,
                                        initialDate: _selectedDate,
                                        firstDate: DateTime(2021),
                                        lastDate: DateTime(2025),
                                      ).then((pickedDate) {
                                        // if (pickedDate != null)
                                        //   setState(() {
                                        //     _selectedDate = pickedDate;
                                        //     DateFormat dateFormat =
                                        //         DateFormat("yyyy-MM-dd");

                                        //     String string =
                                        //         dateFormat.format(pickedDate);
                                        //     print(_selectedDate);
                                        //     print(string);
                                        //     _ETADate = string;
                                        //   });
                                      });
                                    },
                                    textAlign: TextAlign.start,
                                    readOnly: true,
                                    keyboardType: TextInputType.text,
                                    decoration: InputDecoration(
                                      hintText: _selectedDate
                                          .toString()
                                          .substring(0, 10),
                                      hintStyle: const TextStyle(fontSize: 16),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            width: 1,
                                            style: BorderStyle.none,
                                            color: Colors.grey),
                                      ),
                                      suffixIcon:
                                          const Icon(Icons.calendar_month),
                                      contentPadding: const EdgeInsets.only(
                                        left: 10,
                                        right: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Re-assign Mode:',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Container(
                            height: 50.0,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(7.0),
                                border: Border.all(color: Colors.grey)),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButtonFormField<String>(
                                icon: const Icon(Icons.keyboard_arrow_down),
                                isExpanded: true,
                                value: _selectedATM,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedATM = value;
                                  });
                                },
                                items: _atmList.map((atm) {
                                  return DropdownMenuItem<String>(
                                    value: atm,
                                    child: Text(atm),
                                  );
                                }).toList(),
                                decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    hintText: "Select Re-assign Mode",
                                    contentPadding: EdgeInsets.only(
                                        left: 15,
                                        right: 15,
                                        top: 8,
                                        bottom: 8)),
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
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)))),
                            onPressed: () {
                              print('ATM ID: $_selectedATM');
                              if (_selectedATM == 'Auto Assign') {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                        const TemporarilyCeAutoMappingScreen()));
                              }
                              if (_selectedATM == 'Manually Assign') {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                        const TemporarilyCeManuallyMappingScreen()));
                              }
                              if (_selectedATM ==
                                  'Secondary Mapped Channel Executive') {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                        const TemporarilyCeSecondaryMappingScreen()));
                              }

                              // DialogUtils.showCustomDialog(context,
                              //     iconName: "green_tick",
                              //     title: "Success!",
                              //     subtitle:
                              //         "Channel Executive mapping of Ram Mathur for ATM ID - A1AC0010, A1AC0010, A1AC0010, A1AC0010, A1AC0010, A1AC0010, A1AC0010, 1AH01000, 1AH01000, 1AH01000, 1AH01000, A1AC0010, 1AC0010, 1AH01000  and 1AH01000 is successfully mapped. ",
                              //     buttonName: "Okay",
                              //     showHome: false,
                              //     onPressedHome: () {}, onPressed: () {
                              //   Navigator.pop(context);
                              // });
                            },
                            child: const Text('Submit'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
