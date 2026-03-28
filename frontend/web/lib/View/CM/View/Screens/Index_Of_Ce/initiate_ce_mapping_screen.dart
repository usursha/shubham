import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/dialog_utils.dart';

class InitiateCeMappingScreen extends StatefulWidget {
  const InitiateCeMappingScreen({super.key});

  @override
  State<InitiateCeMappingScreen> createState() =>
      _InitiateCeMappingScreenState();
}

class _InitiateCeMappingScreenState extends State<InitiateCeMappingScreen> {
  String _atmId = 'ATM001';
  String _requestedBy = 'John Doe';
  String _reason = 'Replacement';
  String _comment = '';

  String? _selectedExitedExecutive;
  String? _selectedState;
  String? _selectedCity;
  String? _selectedCircleArea;
  String? _selectedChannelExecutive;
  String? _selectedATM;

  List<String> _exitedExecutives = [
    'Executive 1',
    'Executive 2',
    'Executive 3',
    // Add more executives as needed
  ];

  List<String> _states = [
    'State 1',
    'State 2',
    'State 3',
    // Add more states as needed
  ];

  List<String> _cities = [
    'City 1',
    'City 2',
    'City 3',
    // Add more cities as needed
  ];

  List<String> _circleAreas = [
    'Circle/Area 1',
    'Circle/Area 2',
    'Circle/Area 3',
    // Add more circle/areas as needed
  ];

  List<String> _channelExecutives = [
    'Channel Executive 1',
    'Channel Executive 2',
    'Channel Executive 3',
    // Add more channel executives as needed
  ];

  List<String> _atmList = [
    'ATM 1',
    'ATM 2',
    'ATM 3',
    // Add more ATMs as needed
  ];

  @override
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
                    "Initiate Channel Executive mapping",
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
                width: 722,
                decoration: BoxDecoration(
                  color: Color(0XFFDD7208).withOpacity(0.3),
                  border: Border.all(width: 1, color: const Color(0XFFDD7208)),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        "Modifications made on this interface will result in permanent changes to the database.",
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFFDD7208),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Exited Channel Executive:',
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
                                      icon:
                                          const Icon(Icons.keyboard_arrow_down),
                                      isExpanded: true,
                                      value: _selectedExitedExecutive,
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedExitedExecutive = value;
                                        });
                                      },
                                      items: _exitedExecutives.map((executive) {
                                        return DropdownMenuItem<String>(
                                          value: executive,
                                          child: Text(executive),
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
                                  'State:',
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
                                      icon:
                                          const Icon(Icons.keyboard_arrow_down),
                                      isExpanded: true,
                                      value: _selectedState,
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedState = value;
                                        });
                                      },
                                      items: _states.map((state) {
                                        return DropdownMenuItem<String>(
                                          value: state,
                                          child: Text(state),
                                        );
                                      }).toList(),
                                      decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          labelText: "Select State",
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
                                  'City:',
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
                                      icon:
                                          const Icon(Icons.keyboard_arrow_down),
                                      isExpanded: true,
                                      value: _selectedCity,
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedCity = value;
                                        });
                                      },
                                      items: _cities.map((city) {
                                        return DropdownMenuItem<String>(
                                          value: city,
                                          child: Text(city),
                                        );
                                      }).toList(),
                                      decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          labelText: "Select City",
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
                                  'Circle/Area',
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
                                      icon:
                                          const Icon(Icons.keyboard_arrow_down),
                                      isExpanded: true,
                                      value: _selectedCircleArea,
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedCircleArea = value;
                                        });
                                      },
                                      items: _circleAreas.map((circleArea) {
                                        return DropdownMenuItem<String>(
                                          value: circleArea,
                                          child: Text(circleArea),
                                        );
                                      }).toList(),
                                      decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          labelText: "Select Circle/Area",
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
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Mapping for Channel Executive:',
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'ATM List:',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Text(
                            'To select multiple options press “Ctrl”',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: Colors.grey,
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
                                    hintText: "Select",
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
                              DialogUtils.showCustomDialog(context,
                                  iconName: "green_tick",
                                  title: "Success!",
                                  subtitle:
                                      "ATM mapping of Channel Executive “Vinay Rupe” for ATM ID - A1AC0010, A1AC0010, A1AC0010, A1AC0010, A1AC0010, A1AC0010, A1AC0010, 1AH01000, 1AH01000, 1AH01000, 1AH01000, A1AC0010, A1AC0010, 1AH01000 and 1AH01000 is successfully done.",
                                  buttonName: "Okay",
                                  showHome: false,
                                  onPressedHome: () {}, onPressed: () {
                                Navigator.pop(context);
                              });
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
