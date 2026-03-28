import 'dart:html' as html;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/widgets/exited_ce_card_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';

@RoutePage(name: "CePermanentMappingPageRoute")
class CePermanentMappingPage extends StatefulWidget {
  const CePermanentMappingPage({super.key});

  @override
  State<CePermanentMappingPage> createState() => _CePermanentMappingPageState();
}

class _CePermanentMappingPageState extends State<CePermanentMappingPage> {
  late CePermanentMappingBloc cePermanentMappingBloc;
  int selectedFileType = 0;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    cePermanentMappingBloc = CePermanentMappingBloc(
        cePermanentMappingExitedListUc: serviceLocator(),
        cePermanentMappingDataUc: serviceLocator(),
        cePermanentMappingFilterUc: serviceLocator(),
        cePermanentMappingSubmitUc: serviceLocator(),
        cePermanentMappingPrimaryCeUc: serviceLocator(),
        cePermanentMappingSecondaryCeUc: serviceLocator())
      ..add(const LoadExitedCeMappingListEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => cePermanentMappingBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: Padding(
              padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Initiate Channel Executive mapping",
                        style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    "To begin mapping, please select any of the exited/exiting channel executives. ",
                    style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(16),
                  Text(
                    "Select Exiting / Exited Channel Executive:. ",
                    style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
                  ),
                  const Gap(8),
                  BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
                    builder: (context, state) {
                      if (state.exitedCeStatus.isLoading || state.exitedCeStatus.isInitial) {
                        return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                            height: 120,
                            child: const Center(child: SmallCircularLoader()));
                      }

                      if (state.exitedCeStatus.isError) {
                        return SizedBox(
                            height: 100,
                            child: Center(
                                child: Text(
                              state.errorMsg,
                              maxLines: 10,
                            )));
                      }

                      if (state.exitedCeStatus.isSuccess) {
                        if (state.cePermanentMappingExitedListEntity == null || state.cePermanentMappingExitedListEntity!.exitedCeList.isEmpty) {
                          return Column(
                            children: [
                              const NoResultsWidget(),
                              const Gap(4),
                              Text(
                                "There are no exited/exiting CE’s.",
                                maxLines: 2,
                                style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                              )
                            ],
                          );
                        }
                        return Expanded(
                          child: SizedBox(
                            width: 100.w,
                            child: VerticalScrollbarWrapper(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: state.cePermanentMappingExitedListEntity!.exitedCeList.map((item) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: InkWell(
                                      onTap: () {
                                        context.router.push(CePermanentMappingDetailsRoute(userid: item.ceUserId));
                                      },
                                      child: ExitedCeCardWidget(
                                        model: item,
                                        cePermanentMappingBloc: cePermanentMappingBloc,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        );
                      }
                      return const Gap(0);
                    },
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void openDownloadLink(String url) {
    html.AnchorElement anchor = html.AnchorElement(href: url)
      ..target = 'blank'
      ..download = url.split('/').last; // sets filename for download
    anchor.click();
  }
}
