import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/environment.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/assigned_atm_tabs_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/token_sampati_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TargetMtdAssignedAtmScreen extends ConsumerStatefulWidget {
  int tabIndex = 0;
  TargetMtdAssignedAtmScreen({super.key, required this.tabIndex});

  @override
  _TargetMtdAssignedAtmScreenState createState() =>
      _TargetMtdAssignedAtmScreenState();
}

class _TargetMtdAssignedAtmScreenState
    extends ConsumerState<TargetMtdAssignedAtmScreen> {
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

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      String? name = await SharedPrefUtils.getString('username');

      if (FlavorConfig.isProduction()) {
        await ref
            .watch(homeScreenController)
            .fetchLoginProdData(name ?? '', ref);
      } else {
        await TokenSampatiController().fetchLoginData(name ?? '');
      }
      await ref
          .read(targetedMtdCardSampatiController)
          .getTargetMtdAssignedAtm(name ?? ''); // sampati_user_id

      // await ref
      //     .read(targetedMtdCardSampatiController)
      //     .getTargetMtdAssignedAtmUptime(name ?? ''); // sampati_user_id

      // await ref
      //     .read(targetedMtdCardSampatiController)
      //     .getTargetMtdAssignedTransactionAtm(name ?? ''); // sampati_user_id
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          currentFocus.focusedChild!.unfocus();
        }
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtm, 'Assigned ATM’s')}',
              style: TextStyleWrapper.textStyle600(fontSize: 17.sp),
            ),
            leadingWidth: 40,
            leading: GestureDetector(
              onTap: (){
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Assigned Atms Sampatti Screen Filter",
                    action: "Taped on back button"
                ));
                Navigator.pop(context);
              },
                child: SizedBox(
                  height: 24,
                    width: 24,
                    child: Center(
                      child: SvgPicture.asset("assets/images/back_icon.svg",
                        height: 24,
                        width: 24,),
                    ))),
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
                          height: 38,
                          child: TextFormField(
                            controller: ref.watch(targetedMtdCardSampatiController).searchController,
                            onChanged: (value) {
                              if (ref.read(targetedMtdCardSampatiController).selectedTab == 0) {
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Assigned Atms Sampatti Screen",
                                    action: "user entered value in search controller when all selected $value"
                                ));
                                ref.read(targetedMtdCardSampatiController).searchByAtmIdAll(value);
                              }
                              if (ref.read(targetedMtdCardSampatiController).selectedTab == 1) {
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Assigned Atms Sampatti Screen",
                                    action: "user entered value in search controller when Uptime selected $value"
                                ));
                                ref.read(targetedMtdCardSampatiController).searchByAtmIdUptime(value);
                              }

                              if (ref.read(targetedMtdCardSampatiController).selectedTab == 2) {
                                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                    screen: "Assigned Atms Sampatti Screen",
                                    action: "user entered value in search controller when Transaction selected $value"
                                ));
                                ref.read(targetedMtdCardSampatiController).searchByAtmIdTransaction(value);
                              }

                            },
                            decoration: InputDecoration(
                              hintText: 'Search by ATM ID',
                              isDense: true,
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8)),borderSide: new BorderSide(color: CeColors.borderColor)),
                              errorBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8)),borderSide: new BorderSide(color: CeColors.borderColor)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8)),borderSide: new BorderSide(color: CeColors.borderColor)),
                              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(8)),borderSide: new BorderSide(color: CeColors.borderColor)),
                              prefixIcon: SizedBox(
                                width: 22,
                                  height: 22,
                                  child: Center(child: SvgPicture.asset("assets/images/searchbar_icon.svg"))),
                              hintStyle: TextStyleWrapper.textStyle400(fontSize: 17.sp,color: CeColors.titleColor),
                            ),
                            validator: _validateInput,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(child: AssignedAtmTabWidget(tabIndex: widget.tabIndex,)),

                  // Expanded(child: AssignedAtmTabWidget()),
                ],
              ),
            ),
          )),
    );
  }
}
