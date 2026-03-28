import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/atm_details_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/filter_assigned_atm_screen/all_assigned_atm_filter_screen.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view/shared/pagination_data_table_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:ceworkflow/packages/sampati/data/models/target_mtd_assigned_atm_sampati_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class AssignedAtmAllWidget extends ConsumerStatefulWidget {
  int? index;
  AssignedAtmAllWidget(this.index);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<AssignedAtmAllWidget> {


  ScrollController paginationController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(targetedMtdCardSampatiController).selectedTab = widget.index!;
      ref.watch(targetedMtdCardSampatiController).searchController.text = "";
      // ref.watch(targetedMtdCardSampatiController).searchByAtmIdAll('');
      ref.watch(targetedMtdCardSampatiController).allClearFilter(filterType: SampattiFilterTypeEnum.all);
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    var targetMtdAssignedAtmResponse = ref.read(targetedMtdCardSampatiController).allAtmList;

    return ref.watch(targetedMtdCardSampatiController).isAllAtmLoading ?
      SmallCircularLoader() :
         Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${targetMtdAssignedAtmResponse.length} ${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtm, 'Assigned ATM')}',
                      style: TextStyleWrapper.textStyle600(fontSize: 17.sp),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                          screen: "Assigned Atms Sampatti Screen",
                          action: "Taped on filter"
                      ));
                      Navigator.push(
                        NavigationService.navigatorKey.currentState!.context,
                        MaterialPageRoute(
                            builder: (context) => AllAssignedAtmFilterScreen(filterTypeEnum: SampattiFilterTypeEnum.all,)),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0, top: 5, bottom: 5),
                      child: Text(
                        '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsFilter, 'Filter')}',
                        style: TextStyleWrapper.textStyle500(fontSize: 16.sp,color: Colors.redAccent),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Expanded(
                child: Container(
                  child: ListView(
                    controller: paginationController,
                    children: [
                      CustomPaginatedDataTableWidget(
                        controller: paginationController,
                        targetMtdAssignedAtmResponse: targetMtdAssignedAtmResponse,
                        index: widget.index)
                    ],
                  ),
                ),
              ),
            ],
          );
  }
}

