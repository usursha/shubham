import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details_status_chart_bloc/atm_details_status_chart_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details_status_chart_bloc/atm_details_status_chart_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/atm_details_gallery_details_dialog.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/atm_details_status_container.dart';
import 'package:ops360/commons/images/images.dart';

class AtmDetailsStatusList extends StatelessWidget {
  final String atmId;

  const AtmDetailsStatusList({super.key, required this.atmId});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ATM Details | $atmId",
              style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
            ),
            Text(
              "Below, you will find all the specifics regarding Machine details.",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
            ),
          ],
        ),
        Row(
          spacing: 16,
          children: [
            BlocBuilderWrapper<AtmDetailsStatusChartBloc, AtmDetailsStatusChartState>(
              customStatusExtractor: (state) => state.statusDownTimeStatus,
              buildWhen: (previous, current) => previous.statusDownTimeStatus != current.statusDownTimeStatus,
              onSuccess: (context, state) {
                return Row(
                  spacing: 16,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AtmDetailsStatusContainer(
                      iconPath: Images.atmFilledIcon,
                      title: "Status : ",
                      value: state.statusAndDownTimeModel!.status,
                      valueTextColor: state.statusAndDownTimeModel!.isDownStatus
                          ? ColorWrapper.onLayerDanger
                          : ColorWrapper.onLayerSuccess,
                    ),
                    if (state.statusAndDownTimeModel!.isDownStatus)
                      AtmDetailsStatusContainer(
                        iconPath: Images.closeFilledIcon,
                        title: "Down Time : ",
                        value: state.statusAndDownTimeModel!.downTime,
                        valueTextColor: ColorWrapper.onLayerPrimary,
                      )
                  ],
                );
              },
            ),
            // BlocBuilderWrapper<AtmDetailsStatusChartBloc, AtmDetailsStatusChartState>(
            //   customStatusExtractor: (state) => state.statusDownTimeStatus,
            //   buildWhen: (previous, current) => previous.statusDownTimeStatus != current.statusDownTimeStatus,
            //   onSuccess: (context, state) {
            //     return AtmDetailsStatusContainer(
            //       iconPath: Images.closeFilledIcon,
            //       title: "Down Time : ",
            //       value: state.statusAndDownTimeModel!.downTime,
            //       valueTextColor: ColorWrapper.onLayerPrimary,
            //     );
            //   },
            // ),
            AtmDetailsStatusContainer(
              iconPath: Images.headsetIcon,
              title: "Need Help?",
              onTap: () {
                print("Need help?");
              },
            ),
          ],
        )
      ],
    );
  }
}
