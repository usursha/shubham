import 'dart:developer';

import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/task_summary_tabs_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class ViewMoreTaskSummaryScreen extends ConsumerStatefulWidget {
  const ViewMoreTaskSummaryScreen({super.key});

  @override
  ConsumerState<ViewMoreTaskSummaryScreen> createState() =>
      _ViewMoreTaskSummaryScreenState();
}

class _ViewMoreTaskSummaryScreenState
    extends ConsumerState<ViewMoreTaskSummaryScreen> {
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
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return PopScope(
      onPopInvoked: (value) {

        ref.watch(homeScreenController).searchByDowncall("");
        ref.watch(homeScreenController).searchBySiteVisit("");
        ref.watch(homeScreenController).searchBytimeoutTicket("");
        ref.watch(homeScreenController).searchByupdatedTicket("");
        ref.watch(homeScreenController).searchByAtmCashIndent("");
        if (ref.watch(homeScreenController).apiCallStart != true) {
          ref.watch(homeScreenController).startApiCalls(ref);
        }
        ref.watch(homeScreenController).notifyListeners();
      },
      child: Scaffold(
        backgroundColor: ColorWrapper.whiteColor,
          appBar: AppBar(
            centerTitle: true,
            //backgroundColor: Colors.white,
            elevation: 0.0.px,
            leading: GestureDetector(
              onTap: ()
              {
                Navigator.pop(context);
              },
              child: SizedBox(
                  height: 24,
                  width: 24,
                  child: Center(
                    child: SvgPicture.asset("assets/images/back_icon.svg",
                      height: 24,
                      width: 24,),
                  )),
            ),
            title: Text(
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTaskSummary, 'Task Summary')}',
              // style: GoogleFonts.lato(
              //   textStyle: const TextStyle(
              //     fontSize: 17,
              //     fontWeight: AppSize.fw600,
              //     color: Color(0XFF2D2D2D),
              //   ),
              // ),
              style: TextStyleWrapper.textStyle600(
                fontSize: 17.px,
                color: ColorWrapper.blackColor1,
                letterSpacing: -0.4.px,
              ),
            ),
          ),
          body: Container(
            margin: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
            color: ColorWrapper.whiteColor,
            child: Column(
              children: [
                Container(
                  height: 38.px,
                  width: double.infinity,
                  child: TextFormField(
                    controller: ref
                        .watch(homeScreenController)
                        .textEditingController,
                    onChanged: (value) {
                      // if (_formKey.currentState!.validate()) {
                      //   // Form is validated, handle submission here
                      //   String inputText = _textEditingController.text;
                      // }

                      if (value.length == 0) {
                        if (ref.watch(homeScreenController).apiCallStart != true) {
                          ref.watch(homeScreenController).startApiCalls(ref);
                        }
                      } else {
                        if (ref.watch(homeScreenController).apiCallStart != false) {
                          ref.watch(homeScreenController).stopTimer();
                        }
                      }

                      if (ref.watch(homeScreenController).controllerTabView == 0) {
                        ref.watch(homeScreenController).searchByDowncall(value);
                      }
                      // if (ref.watch(homeScreenController).controllerTabView == 1) {
                      //   ref.watch(homeScreenController).searchBySiteVisit(value);
                      // }
                      if (ref.watch(homeScreenController).controllerTabView == 1) {
                        ref.watch(homeScreenController).searchBytimeoutTicket(value);
                      }
                      if (ref.watch(homeScreenController).controllerTabView == 2) {
                        ref.watch(homeScreenController).searchByupdatedTicket(value);
                      }
                      // if (ref.watch(homeScreenController).controllerTabView == 4) {
                      //   ref.watch(homeScreenController).searchByAtmCashIndent(value);
                      // }

                      ref.watch(homeScreenController).notifyListeners();
                    },
                    decoration: InputDecoration(
                      labelText: 'Search ',
                      fillColor: ColorWrapper.whiteColor,
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color:
                            ColorWrapper.greyColor2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color:
                            ColorWrapper.greyColor2),
                      ),
                      border: new OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(),
                      ),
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
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(top: 12.px),
                    child: TaskSummaryTabWidget(),
                  ),
                ),
              ],
            ),
          )
      ),
    );
  }
}
