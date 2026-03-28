import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_response.dart';
import 'package:ceworkflow/app/models/language_model/dashboard_screen_translation_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/assigned_atm_filter.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/atm_details_screen.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../models/telemetry/telemetry_model.dart';

class AssignedAtmScreen extends ConsumerStatefulWidget {
  bool? showBack;

  AssignedAtmScreen({super.key, this.showBack = false});

  @override
  _AssignedAtmScreenState createState() => _AssignedAtmScreenState();
}

class _AssignedAtmScreenState extends ConsumerState<AssignedAtmScreen> {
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

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(assignedAtmController).getAssignedAtm();
      if (ref.watch(homeScreenController).apiCallStart != false) {
        ref.watch(homeScreenController).stopTimer();
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    var assignedAtmResponse = ref.read(assignedAtmController).assignedAtmResponse;
    return Scaffold(
        backgroundColor: Color(0XFFF2F2F2),
        appBar: AppBar(
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0.0,
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              if (widget.showBack!) {
                Navigator.pop(context);
              } else {
                ref.watch(bottomNavigationBarViewModelProvider).selectedIndex =
                    0;
                ref
                    .watch(bottomNavigationBarViewModelProvider)
                    .notifyListeners();
              }
            },
            child: SizedBox(
                height: 24,
                width: 24,
                child: Center(
                  child: SvgPicture.asset(
                    "assets/images/back_icon.svg",
                    height: 24,
                    width: 24,
                  ),
                )),
          ),
          automaticallyImplyLeading: widget.showBack!,
          title: Text(
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtm, 'Assigned ATM’s')}',
              style: TextStyleWrapper.textStyle600(fontSize: 17.sp)),
          bottom: PreferredSize(
              preferredSize: Size.fromHeight(70),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: CeColors.borderColor)),
                margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        child: TextFormField(
                          controller: _textEditingController,
                          onChanged: (value) {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Assigned ATM's",
                                action: "Taped on search box with text $value"
                            ));
                            ref
                                .read(assignedAtmController)
                                .searchByAtmId(value);
                          },
                          decoration: InputDecoration(
                              hintText: 'Search by Bank,Location and ATM ID',
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                size: 20.sp,
                              ),
                              hintStyle: TextStyleWrapper.textStyle400(
                                  color: CeColors.grayColor, fontSize: 15.sp)),
                          validator: _validateInput,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ),
        body: ref.watch(assignedAtmController).isATMDataLoaded ?
        SmallCircularLoader() :
        GestureDetector(
                onTap: () {
                  FocusScopeNode currentFocus = FocusScope.of(context);
                  if (!currentFocus.hasPrimaryFocus &&
                      currentFocus.focusedChild != null) {
                    currentFocus.focusedChild!.unfocus();
                  }
                },
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardTotal, 'Total')}: ${assignedAtmResponse!.length}',
                                  style: TextStyleWrapper.textStyle600(
                                      fontSize: 17.sp)),
                            ),
                            GestureDetector(
                              onTap: () {
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Assigned ATM's",
                                    action: "Taped on start travel in slide action"
                                ));
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            AssignedAtmFilter()));
                              },
                              child: Text(
                                  '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter')}',
                                  style: TextStyleWrapper.textStyle600(
                                      fontSize: 17.sp,
                                      color: CeColors.redColor)),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Expanded(
                            child: SingleChildScrollView(
                          child: assignedAtmResponse.length != 0
                              ? Column(
                                  children: [
                                    CardWidget(
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(15),
                                            ),
                                            color: Colors.white),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 20, right: 20, top: 20),
                                          child: ListView.builder(
                                              shrinkWrap: true,
                                              physics: NeverScrollableScrollPhysics(),
                                              itemCount: assignedAtmResponse?.length ?? 0,
                                              itemBuilder:
                                                  (BuildContext context,
                                                      int index) {
                                                return getCustomCard(
                                                    assignedAtmResponse[index],
                                                    lpc,
                                                    dashboardScreenLtResponse);
                                              }),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                )
                              : NoDataFoundWidget(),
                        )),

                        // Expanded(child: AssignedAtmTabWidget()),
                      ],
                    ),
                  ),
                ),
              )
            );
  }

  Widget getCustomCard(AssignedAtmResponse assignedAtmResponse, lpc,
      DashboardScreenLtResponse? dashboardScreenLtResponse) {
    return InkWell(
      onTap: () async {
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "Assigned ATM's",
            action: "Atm details card clicked in list view."
        ));
        DialogUtils.showLoader(
            NavigationService.navigatorKey.currentState!.context);
        int? tempDT = await ref
            .read(assignedAtmController)
            .getAssignedAtmDetails(assignedAtmResponse.atmId!);

        await ref
            .read(assignedAtmController)
            .getAssignedAtmTicketHistory(assignedAtmResponse.atmId!);

        if (tempDT == 1) {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
          Navigator.push(
            NavigationService.navigatorKey.currentState!.context,
            MaterialPageRoute(builder: (context) => AtmDetailsScreen()),
          );
        } else {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();

          DialogUtils.showCustomError(
              NavigationService.navigatorKey.currentContext!,
              'Details not found',
              '');
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmNo, 'ATM No')}.',
              style: TextStyleWrapper.textStyle400(
                  fontSize: 16.sp, color: CeColors.grayColor)),
          GestureDetector(
            onLongPress: () async {
              await Clipboard.setData(
                  ClipboardData(text: assignedAtmResponse.atmId ?? ""));
            },
            child: Row(
              children: [
                Text('${assignedAtmResponse.atmId ?? ''}',
                    style: TextStyleWrapper.textStyle600(
                        color: AppColor.redDarkColor, fontSize: 17.sp)),
                SvgPicture.asset("assets/images/chevron_right.svg")
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
                        style: TextStyleWrapper.textStyle400(
                            color: CeColors.grayColor, fontSize: 17.sp)),
                    Text('${assignedAtmResponse.bank ?? ''}',
                        style: TextStyleWrapper.textStyle600(
                            color: CeColors.blackColor, fontSize: 17.sp)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsLocation, 'Location')}',
                        style: TextStyleWrapper.textStyle400(
                            color: CeColors.grayColor, fontSize: 17.sp)),
                    Text('${assignedAtmResponse.location ?? ''}',
                        style: TextStyleWrapper.textStyle600(
                            color: CeColors.blackColor, fontSize: 17.sp)),
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Divider()
        ],
      ),
    );
  }
}
