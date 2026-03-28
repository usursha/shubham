import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/presentation/bloc/manual_assigend_ce_event.dart';
import '../../../../../../Common_Widgets/custom_down_button.dart';
import '../../../../../../Common_Widgets/filter_widgets/filter_button.dart';
import '../../../../../../Common_Widgets/loaders.dart';
import '../../../../../../Common_Widgets/no_data_found_widget.dart';
import '../../../../../core/boot_up/injection_container.dart';
import '../../../../../core/routing/auto_route.gr.dart';
import '../../../../ce_details/presentation/bloc/ce_details_event.dart';
import '../bloc/manual_assigned_ce_bloc.dart';
import '../bloc/manual_assigned_ce_state.dart';
import '../widgets/ce_temp_mapping_table_widget.dart';
import '../widgets/exited_temp_ce_card_widget.dart';


@RoutePage()
class ManualAssignedCeScreen extends StatefulWidget {
  final String? userid;
  const ManualAssignedCeScreen({
    super.key,
    @QueryParam('userid') this.userid,
  });

  @override
  State<ManualAssignedCeScreen> createState() => _TempMappingScreenState();
}

class _TempMappingScreenState extends State<ManualAssignedCeScreen> {
  late ManualAssignedCeBloc manualTempCeBloc;
  TextEditingController searchController = TextEditingController();
  String userId = "";

  @override
  void initState() {
    userId = widget.userid ?? "";
    manualTempCeBloc = ManualAssignedCeBloc(
        ceMappingDetailsDataUseCase: serviceLocator(),
        secondaryCeDataUseCase: serviceLocator(),
        ceTempMappingFilterUc: serviceLocator(),
        ceTempDetailsUc: serviceLocator())
      ..add(CeTempDetailsEvent(userId:userId))
       ..add(CeMappingDetailsEvent(userId: userId));
      // ..add(SecondaryCeDataEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => manualTempCeBloc,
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
                  // Row(
                  //   children: [
                  //     InkWell(
                  //       onTap: () {
                  //         context.router.navigate(const CePermanentMappingPageRoute());
                  //       },
                  //       child: Row(
                  //         mainAxisSize: MainAxisSize.min,
                  //         children: [
                  //           Text(
                  //             "Initiate Channel Executive mapping",
                  //             style: TextStyleWrapper.textStyle600(fontSize: 14, color: const Color(0xFF8E8E8E)),
                  //           ),
                  //           const Gap(8),
                  //           SvgPicture.asset("assets/images/caret_right.svg"),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16,
                      children: [
                        SizedBox(
                          width: 65.w,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Temporary Channel Executive mapping",
                                    style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                                  ),
                                ],
                              ),
                              const Gap(4),
                              Text(
                                "Modifications made on this interface will result in permanent changes to the database.",
                                style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                              ),
                              const Gap(16),
                              Text(
                                "Temporary Mapping change for:",
                                style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
                              ),
                              Expanded(
                                  child: VerticalScrollbarWrapper(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Gap(8),
                                          BlocBuilder<ManualAssignedCeBloc, ManualAssignedCeState>(
                                            bloc: manualTempCeBloc,
                                            builder: (context, state) {

                                              if (state.ceTempDetailsStatus!.isLoading || state.ceTempDetailsStatus!.isInitial) {
                                                return Container(
                                                    padding: const EdgeInsets.all(16),
                                                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                                    height: 120,
                                                    width: 65.w,
                                                    child: const Center(child: SmallCircularLoader()));
                                              }

                                              if (state.ceTempDetailsStatus!.isError) {
                                                return SizedBox(
                                                    height: 100,
                                                    child: Center(
                                                        child: Text(
                                                          state.errorMsg ?? "",
                                                          maxLines: 10,
                                                        )));
                                              }

                                              if (state.ceTempDetailsStatus!.isSuccess) {
                                                // if (state.ceMappingDetailsEntity == null) {
                                                //   return const NoDataFoundWidget();
                                                // }
                                                return ExitedTempCeCardWidget(
                                                    width: 65.w,
                                                    model: state.ceTempDetailsEntity!.ceDetailsResponse[0],
                                                    manualAssignedCeBloc: manualTempCeBloc);
                                              }
                                              return const Gap(0);
                                            },
                                          ),
                                          const Gap(16),
                                          Text(
                                            "Select ATMs and allocate them to available CEs from the list:",
                                            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
                                          ),
                                          const Gap(8),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Row(
                                                children: [
                                                  FilterButtonWidget(filterCount: 0, onTap: () {}),
                                                  const Gap(16),
                                                  AutocompleteTextFieldWrapper(
                                                      inputFormatters: [],
                                                      // suffixWidget: state.galleryImageListStatus.isLoading ||
                                                      //     state.galleryImageListStatus.isInitial
                                                      //     ? const Center(child: SmallCircularLoader())
                                                      //     : null,
                                                      items: [],
                                                      onChanged: (value) {
                                                        searchController.text = value.value;
                                                      },
                                                      onFieldSubmitted: (value) {
                                                        searchController.text = value;
                                                      },
                                                      controller: searchController)
                                                ],
                                              ),
                                              const Gap(16),
                                              // ValueListenableBuilder(
                                              //    // valueListenable: cePermanentMappingBloc.,
                                              //     builder: (context, selectedCeLocalValue, child) {
                                              //       return WebDropdown2Wrapper(
                                              //         width: (100.w / 4) - 48,
                                              //         dropdownBgColor: ColorWrapper.whiteColor,
                                              //         boxConstraints: const BoxConstraints(
                                              //           minWidth: 170,
                                              //           maxWidth: 170,
                                              //         ),
                                              //         value: selectedCeLocalValue,
                                              //         hintText: "Select assigned CE",
                                              //         items: [],
                                              //         onChanged: (value) {
                                              //           // cePermanentMappingBloc.selectedDropdownCe.value = value;
                                              //         },
                                              //       );
                                              //     }),
                                            ],
                                          ),
                                          const Gap(8),
                                          CeTempMappingTableWidget( ceTempMappingBloc: manualTempCeBloc, userId: widget.userid ?? "",)
                                        ],
                                      ))),
                            ],
                          ),
                        ),
                        // Expanded(
                        //   child: CePermanentMappingSecondaryCeWidget(cePermanentMappingBloc: cePermanentMappingBloc),
                        // )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
