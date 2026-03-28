import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ce_temp_mapping/data/models/ce_mapping_details_response.dart';
import 'package:ops360/app/feature/ce_temp_mapping/presentation/bloc/ce_temp_mapping_event.dart';
import '../../../../../../Common_Widgets/custom_down_button.dart';
import '../../../../../Common_Widgets/loaders.dart';
import '../../../../core/boot_up/injection_container.dart';
import '../bloc/ce_temp_mapping_bloc.dart';
import '../bloc/ce_temp_mapping_state.dart';
import '../widgets/atm_mapping_status_card.dart';
import '../widgets/mapping_tile.dart';

@RoutePage()
class TempMappingScreen extends StatefulWidget {
  const TempMappingScreen({super.key});

  @override
  State<TempMappingScreen> createState() => _TempMappingScreenState();
}

class _TempMappingScreenState extends State<TempMappingScreen> {

  @override
  Widget build(BuildContext buildContext) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => CeTempMappingBloc(
                  ceMappingDetailsDataUseCase: serviceLocator(),
                )..add(CeMappingDetailsEvent())),
      ],
      child: ResponsiveSizer(
          context: buildContext,
          builder: (context, orientation, p0) {
            return Scaffold(
              backgroundColor: ColorWrapper.backgroundColor,
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  const Gap(16),
                  Text(
                    "Initiate Temporary Channel Executive mapping",
                    style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                  ),
                  Text(
                    "Select a channel Executive to initiate temporary mapping during the leave period.",
                    style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  Container(
                    height: 292,
                    width: 1280,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: ColorWrapper.whiteColor, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 16,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text("Channel Executive", style: TextStyleWrapper.textStyle400(fontSize: 14, color: const Color(0XFF222222))),
                                BlocBuilder<CeTempMappingBloc, CeTempMappingState>(builder: (context, state) {
                                  debugPrint("selectedItem ${state.selectedItem}");
                                  debugPrint("selectedIndex ${state.selectedIndex}");
                                  if (state.ceMappingDetailsStatus!.isLoading) {
                                    debugPrint("temp loading called");
                                    return const SmallCircularLoader();
                                  }

                                  if (state.ceMappingDetailsStatus!.isError) {
                                    debugPrint("temp error called");
                                    return Text(state.errorMsg);
                                  }

                                  if (state.ceMappingDetailsStatus!.isSuccess) {
                                    return SizedBox(
                                      width: 333,
                                      height: 40,
                                      child: CommonDropdownButton<String>(
                                        items: state.ceMappingDetailsEntity?.ceMappingDetailsResponseModel.map((e) {
                                              return e.fullName ?? "";
                                            }).toList() ??
                                            [],
                                        selectedValue: state.selectedItem,
                                        iconHeight: 7.5,
                                        iconWidth: 13.75,
                                        width: 333,
                                        height: 40,
                                        onChanged: (val) {
                                          context.read<CeTempMappingBloc>().add(ItemChangeEvent(selectedItem: val));
                                        },
                                        hintText: "Select",
                                      ),
                                    );
                                  }

                                  return Container();
                                }),
                              ],
                            ),
                            BlocBuilder<CeTempMappingBloc, CeTempMappingState>(builder: (context, state) {
                              if (state.ceMappingDetailsStatus!.isSuccess) {
                                if (state.selectedItem == null) {
                                  return Container();
                                }
                                CeTempMappingDetailsResponseModel? data = state.ceMappingDetailsEntity?.ceMappingDetailsResponseModel.firstWhere((e) {
                                  return e.fullName == state.selectedItem;
                                });
                                return ATMMappingStatusCard(
                                  ceMappingData: data!,
                                );
                              }
                              return Container();
                            }),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            Text("Re-Assign Mode", style: TextStyleWrapper.textStyle400(fontSize: 14, color: const Color(0XFF222222))),
                            BlocBuilder<CeTempMappingBloc, CeTempMappingState>(builder: (context, state) {
                              debugPrint("121-------------");
                              final map = context.read<CeTempMappingBloc>().map;
                              debugPrint("125-------------");
                              return Row(
                                spacing: 16,
                                children: List.generate(map.length, (index) {
                                  return AutoAssignToggle(
                                    headerText: map.values.toList()[index][0],
                                    footerText: map.values.toList()[index][1],
                                    currentIndex: index,
                                    selectedIndex: state.selectedIndex,
                                    onTap: () {
                                      context.read<CeTempMappingBloc>().add(MappingChangeEvent(selectedItem: index));
                                    },
                                  );
                                }),
                              );
                            }),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            const Spacer(),
                            BlocBuilder<CeTempMappingBloc, CeTempMappingState>(
                                builder: (context, state) {
                                return OutlineButtonWrapper(
                                    isDisable: (state.selectedItem != "" && state.selectedItem != null),
                                    text: "Reset", onTap: () {
                                 // context.read<CeTempMappingBloc>().add(ResetButtonEvent());
                                }, width: 160);
                              }
                            ),
                            BlocBuilder<CeTempMappingBloc, CeTempMappingState>(
                              builder: (context, state) {
                                return ButtonWrapper(
                                    isDisable: (state.selectedItem == "" || state.selectedItem == null),
                                    text: "Submit", onTap: () {
                                  if(state.ceMappingDetailsEntity?.ceMappingDetailsResponseModel == null){
                                    return;
                                  }
                                  context.read<CeTempMappingBloc>().submitMappingEvent(state.selectedIndex,buildContext,
                                      state.ceMappingDetailsEntity?.ceMappingDetailsResponseModel.firstWhere((e){return e.fullName == state.selectedItem;}).userName ?? "");
                                }, width: 160);
                              }
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
