import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/custome_tabs/target_mtd_assigned_atm_screen.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class TransactionTargetMtdWidget extends ConsumerWidget {
  const TransactionTargetMtdWidget({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final dashboardScreenLtResponse =
        ref.watch(languageProvider).dashboardScreenLtResponse;

    return GestureDetector(
      onTap: (ref
          .watch(
          targetedMtdCardSampatiController)
          .dashboardSampatiResponse !=
          null &&
          ref
              .watch(
              targetedMtdCardSampatiController)
              .dashboardSampatiResponse
              ?.data !=
              null)
          ? () async {

        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "HomeScreen",
            action: "Sampatti card transaction clicked"
        ));
        DialogUtils.showLoader(NavigationService
            .navigatorKey.currentState!.context);

        await ref.read(targetedMtdCardSampatiController).getTargetMtdAssignedAtmFilter(ref: ref);

        Navigator.of(NavigationService
            .navigatorKey.currentState!.context)
            .pop();

        Navigator.push(
          NavigationService.navigatorKey
              .currentState!.context,
          MaterialPageRoute(
              builder: (context) =>
                  TargetMtdAssignedAtmScreen(tabIndex: 2,)),
        );
      }
          : null,
      child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset('assets/images/login/transaction.svg'),
      SizedBox(
        width: 10,
      ),
      Expanded(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'Transaction',
              style: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 14.sp)
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '${ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.actualData?.actualTransaction ?? "0"}',
                  style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
              ),
              Text(
                ' of ${ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse?.data?.targetData?.targetTransaction ?? '0'}',
                  style: TextStyleWrapper.textStyle400(color: CeColors.lightGrayColor,fontSize: 14.sp)
              ),
            ],
          ),
        ],
      )),
            ],
          ),
    );
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}
