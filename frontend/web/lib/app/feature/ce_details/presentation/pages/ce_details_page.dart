import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/web_scaffold_wrapper.dart';
import 'package:flutter_framework/app/feature/web_charts/machines_chart/machines_chart.dart';
import 'package:flutter_framework/app/feature/web_charts/mtd_uptime_chart/mtd_uptime_chart.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/app/feature/ce_details/presentation/bloc/ce_details_bloc.dart';
import 'package:ops360/app/feature/ce_details/presentation/bloc/ce_details_event.dart';
import 'package:ops360/app/feature/ce_details/presentation/bloc/ce_details_state.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../../../../Utils/Constants/colors.dart';
import '../../../../../Utils/Constants/size.dart';
import '../../../../core/boot_up/injection_container.dart';

class CeDetailsPage extends StatelessWidget {
  final ScrollController _tableScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  CeDetailsPage({super.key});

  @override
  Widget build(BuildContext buildContext) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // _tableScrollController.addListener(() {
      //   buildContext.read<CeDetailsBloc>().add(ScrollChangeEvent(offset: _tableScrollController.offset));
      // });
    });

    final dashBoardBloc = CeDetailsBloc(machinesDataUc: serviceLocator(), mtdUptimeUseCase: serviceLocator());

    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => dashBoardBloc
              ..add(MachinesDataEvent())
              ..add(MtdUptimeEvent())
              ..add(CeNameEvent())),
      ],
      child: Container(
        // height: MediaQuery.of(buildContext).size.height*0.5,
        padding: const EdgeInsets.only(right: 16, top: 16, left: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<CeDetailsBloc, CeDetailsState>(builder: (context, state) {
              if (state.ceNameStatus!.isLoading) {
                return const Center(
                  child: SmallCircularLoader(),
                );
              }
              if (state.ceNameStatus!.isError) {
                return const Center(
                  child: Text("No data found"),
                );
              }
              if (state.ceNameStatus!.isSuccess) {
                return titleWidget(cesFirstName: state.ceName);
              }
              return Container();
            }),
            const Gap(10),
            Row(
              children: [
                BlocBuilder<CeDetailsBloc, CeDetailsState>(builder: (context, state) {
                  if (state.mtdUptimeStatus!.isLoading) {
                    return const Center(
                      child: SmallCircularLoader(),
                    );
                  }
                  if (state.mtdUptimeStatus!.isError) {
                    return const Center(
                      child: Text("No data found"),
                    );
                  }
                  if (state.mtdUptimeStatus!.isSuccess) {
                    return MtdUptimeGraphWidget(
                      showSlider: true,
                      lastUpdated: state.lastUpdatedAt ?? "",
                      dropdownItems: state.mtdUptimeEntity!.mtdUptimeResponse.map((e) => e.bankName ?? "").toList(),
                      selectedValue: state.selectedMtdUptimeValue,
                      mtdUptimeResponse: state.mtdUptimeEntity?.mtdUptimeResponse
                          .map((e) => MtdModel(bankName: e.bankName, mtdData: e.mtdUptime, lastUpdatedAt: e.dateTime))
                          .toList(),
                      sliderValue: state.sliderValue ?? 0,
                      onDropdownChanged: (String? value) {
                        context.read<CeDetailsBloc>().add(MtdItemChangeEvent(selectedItem: value));
                      },
                    );
                  }
                  return Container();
                }),
                const Gap(12),
                BlocBuilder<CeDetailsBloc, CeDetailsState>(builder: (context, state) {
                  if (state.machinesStatus!.isLoading) {
                    return const Center(
                      child: SmallCircularLoader(),
                    );
                  }
                  if (state.machinesStatus!.isError) {
                    return const Center(
                      child: Text("No data found"),
                    );
                  }
                  if (state.machinesStatus!.isSuccess) {
                    return MachinesChartWidget(
                      title: 'Machines',
                      assignedCount: state.machinesEntity?.machinesResponse.totalAtm ?? 0,
                      operationalCount: state.machinesEntity?.machinesResponse.upAtm ?? 0,
                      downCount: state.machinesEntity?.machinesResponse.downAtm ?? 0,
                    );
                  }
                  return Container();
                }),
                const Gap(12),
              ],
            ),
            const Gap(20)
          ],
        ),
      ),
    );
  }

  Widget titleWidget({required String? cesFirstName}) {
    return Row(children: [
      Expanded(
          child: Row(
        children: [
          Text(
            "Welcome back, ",
            style: GoogleFonts.lato(
              textStyle:
                  TextStyle(fontSize: 17, fontWeight: AppSize.fw400, color: AppColor.blackColor, letterSpacing: -0.4),
            ),
          ),
          Text(
            "${cesFirstName}",
            style: GoogleFonts.lato(
              textStyle:
                  TextStyle(fontSize: 17, fontWeight: AppSize.fw600, color: AppColor.redColor, letterSpacing: -0.4),
            ),
          ),
        ],
      )),
      //--------->Commenting widgets as mahesh sir and ravi sir suggested once API available update here.
      // Row(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     ElevatedButton(
      //         onPressed: () {
      //           if (!_isTimerRunning) {
      //             _startTimer();
      //           } else {
      //             _stopTimer();
      //           }
      //         },
      //         child: Text(
      //           _isTimerRunning
      //               ? "Disable Auto Refresh"
      //               : "Enable Auto Refresh",
      //           style: GoogleFonts.lato(
      //             textStyle: TextStyle(
      //               fontSize: 13,
      //               fontWeight: AppSize.fw400,
      //               color: _isTimerRunning ? AppColor.redColor : Colors.green,
      //             ),
      //           ),
      //         )),
      //     SizedBox(
      //       width: 20,
      //     ),
      //     Text(
      //       "Last Updated @ ",
      //       style: GoogleFonts.lato(
      //         textStyle: const TextStyle(
      //             fontSize: 13,
      //             fontWeight: AppSize.fw400,
      //             color: AppColor.blackColor,
      //             letterSpacing: -0.4),
      //       ),
      //     ),
      //     Padding(
      //       padding: const EdgeInsets.only(right:10.0),
      //       child: Text(
      //         "$lastUpadatedTime",
      //         style: GoogleFonts.lato(
      //           textStyle: const TextStyle(
      //               fontSize: 13,
      //               fontWeight: AppSize.fw400,
      //               color: AppColor.redColor,
      //               letterSpacing: -0.4),
      //         ),
      //       ),
      //     ),
      //   ],
      // )
    ]);
  }
}
