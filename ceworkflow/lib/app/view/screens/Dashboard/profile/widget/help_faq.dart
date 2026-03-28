import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class HelpFaqScreen extends ConsumerStatefulWidget {
  const HelpFaqScreen({super.key});

  @override
  //ConsumerState<HelpFaqScreen> createState() => _HelpFaqScreenState();
  _HelpFaqScreenState createState() => _HelpFaqScreenState();
}

class _HelpFaqScreenState extends ConsumerState<HelpFaqScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter some text';
    }
    return null;
  }

  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(profileController).getCustomerCarenum();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0XFFF2F2F2),
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Help & FAQ',
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 17,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Column(
              children: [
                SizedBox(
                  height: 7,
                ),
                AppVersionWidget(),
                SizedBox(
                  height: 7,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        child: TextFormField(
                          controller: _textEditingController,
                          onTap: (){
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Help & FAQ",
                                action: "Taped on textFiled"
                            ));
                          },
                          onChanged: (value) {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Help & FAQ",
                                action: "user entered value in search controller $value"
                            ));
                            if (_formKey.currentState!.validate()) {
                              // Form is validated, handle submission here
                              String inputText = _textEditingController.text;
                            }
                          },
                          decoration: InputDecoration(
                            labelText: 'Search',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(
                              Icons.search,
                              size: 27,
                            ),
                            labelStyle: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 17,
                                fontWeight: AppSize.fw400,
                                color: Color(0XFFB3B3B3),
                              ),
                            ),
                          ),
                          validator: _validateInput,
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                    child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 15,
                      ),
                      Card(
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15),
                              ),
                              color: Colors.white),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Popular queries',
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
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(50),
                                            ),
                                            color: Color(0XFFFFEBEE)),
                                        child: Center(
                                          child: Icon(
                                            Icons.list_alt,
                                            color: Color(0XFFB1000E),
                                            size: 20,
                                          ),
                                        )),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Lorem ipsum dolor sit amet, consectetur',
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
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(50),
                                            ),
                                            color: Color(0XFFFFEBEE)),
                                        child: Center(
                                          child: Icon(
                                            Icons.list_alt,
                                            color: Color(0XFFB1000E),
                                            size: 20,
                                          ),
                                        )),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Lorem ipsum dolor sit amet, consectetur',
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
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15),
                              ),
                              color: Colors.white),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Guided Steps',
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
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(50),
                                            ),
                                            color: Color(0XFFFFEBEE)),
                                        child: Center(
                                          child: Icon(
                                            Icons.copy,
                                            color: Color(0XFFB1000E),
                                            size: 20,
                                          ),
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
                                            'Lorem ipsum dolor sit amet, consectetur',
                                            style: GoogleFonts.lato(
                                              textStyle: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: AppSize.fw600,
                                                color: Color(0XFF2D2D2D),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed malesuada varius nisi.',
                                                  style: GoogleFonts.lato(
                                                    textStyle: const TextStyle(
                                                      fontSize: 15,
                                                      fontWeight: AppSize.fw400,
                                                      color: Color(0XFF737373),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            'Get Started',
                                            style: GoogleFonts.lato(
                                              textStyle: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: AppSize.fw400,
                                                color: Color(0XFFFF0026),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(50),
                                            ),
                                            color: Color(0XFFFFEBEE)),
                                        child: Center(
                                          child: Icon(
                                            Icons.copy,
                                            color: Color(0XFFB1000E),
                                            size: 20,
                                          ),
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
                                            'Lorem ipsum dolor sit amet, consectetur',
                                            style: GoogleFonts.lato(
                                              textStyle: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: AppSize.fw600,
                                                color: Color(0XFF2D2D2D),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed malesuada varius nisi.',
                                                  style: GoogleFonts.lato(
                                                    textStyle: const TextStyle(
                                                      fontSize: 15,
                                                      fontWeight: AppSize.fw400,
                                                      color: Color(0XFF737373),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            'Get Started',
                                            style: GoogleFonts.lato(
                                              textStyle: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: AppSize.fw400,
                                                color: Color(0XFFFF0026),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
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
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15),
                              ),
                              color: Colors.white),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Need More Help?',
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
                                GestureDetector(
                                  onTap: () async{
                                    ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                        screen: "Help & FAQ",
                                        action: "Taped on contact number"
                                    ));
                                    DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                                    // await ref.read(updateTicketDownTimeController).postCommonKnowlarityCall(agentContactNumber: ref.watch(profileController).customerCareModel!.contactNo.toString());
                                    final Uri phoneUri = Uri(scheme: 'tel', path: ref.watch(profileController).customerCareModel!.contactNo.toString());
                                    if (await canLaunch(phoneUri.toString())) {
                                      await launch(phoneUri.toString());
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: Colors.red,
                                          content: Text('Could not launch $phoneUri'),
                                        ),
                                      );
                                      throw 'Could not launch $phoneUri';
                                    }
                                    Navigator.of(NavigationService
                                        .navigatorKey.currentState!.context)
                                        .pop();
                                    // _launchDailer(ref.watch(profileController).customerCareModel!.contactNo.toString());
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(15),
                                        ),
                                        color: Color(0XFFFFEBEE)),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Container(
                                              width: 30,
                                              height: 30,
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.all(
                                                    Radius.circular(50),
                                                  ),
                                                  color: Color(0XFFFFEBEE)),
                                              child: Center(
                                                child: Icon(
                                                  Icons.call,
                                                  color: Color(0XFFB1000E),
                                                  size: 20,
                                                ),
                                              )),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Column(
                                            children: [
                                              Text(
                                                'Customer Care',
                                                style: GoogleFonts.lato(
                                                  textStyle: const TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: AppSize.fw600,
                                                    color: Color(0XFF2D2D2D),
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                '${ref.watch(profileController).customerCareModel != null ? ref.watch(profileController).customerCareModel?.contactNo ?? '' : ""}',
                                                style: GoogleFonts.lato(
                                                  textStyle: const TextStyle(
                                                    fontSize: 15,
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
                                ), // customer_care
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                      color: Colors.white),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Container(
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(50),
                                                ),
                                                color: Color(0XFFFFEBEE)),
                                            child: Center(
                                              child: Icon(
                                                Icons.bug_report,
                                                color: Color(0XFFB1000E),
                                                size: 20,
                                              ),
                                            )),
                                        SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          'Send Feedback',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: AppSize.fw600,
                                              color: Color(0XFF2D2D2D),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ), // Send feedback
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      )
                    ],
                  ),
                )),

                // Expanded(child: AssignedAtmTabWidget()),
              ],
            ),
          ),
        ));
  }

  void _launchDailer(String mobNo) async{

    final Uri url = Uri(scheme: 'tel', path: mobNo);
    if(await canLaunchUrl(url)){
      await launchUrl(url);
    }
    else{
      throw "Could Not open";
    }
  }
}
