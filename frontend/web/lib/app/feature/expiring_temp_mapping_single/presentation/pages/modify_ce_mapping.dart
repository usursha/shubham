import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/web_dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/no_data_found_wrapper.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/modify_ce_mapping/modify_ce_mapping_bloc.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/modify_ce_mapping_secondary_ce_widget.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/modify_ce_mapping_table_widget.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/widgets/modify_primary_ce_card_widget.dart';

@RoutePage(name: "ModifyCeMappingRoute")
class ModifyCeMapping extends StatefulWidget {
  final String userid;

  const ModifyCeMapping({
    super.key,
    @queryParam this.userid = "",
  });

  @override
  State<ModifyCeMapping> createState() => _ModifyCeMappingState();
}

class _ModifyCeMappingState extends State<ModifyCeMapping> {
  late ModifyCeMappingBloc modifyCeMappingBloc;
  String userId = "";
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    userId = widget.userid;
    modifyCeMappingBloc = ModifyCeMappingBloc(
        modifyCeMappingDataUseCase: serviceLocator(), modifyCeMappingPrimaryCeUc: serviceLocator(), modifyCeMappingSecondaryCeUc: serviceLocator())
      ..add(LoadModifyCeMappingDataEvent(userId: userId))
      ..add(LoadModifyCeMappingPrimaryCeDetailsEvent(userId: userId))
      ..add(ModifyCeMappingLoadSecondaryCeListEvent(userId: userId, atmId: ""));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => modifyCeMappingBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return GestureDetector(
            behavior: HitTestBehavior.translucent, // lets taps pass through
            onTap: () {
              FocusScope.of(context).unfocus(); // dismiss keyboard
            },
            child: Scaffold(
              backgroundColor: ColorWrapper.backgroundColor,
              body: Padding(
                padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            context.router.navigate(const ExpiringTempMappingRoute());
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Index of Temporary Mapped Channel Executives",
                                style: TextStyleWrapper.textStyle600(fontSize: 14, color: const Color(0xFF8E8E8E)),
                              ),
                              const Gap(8),
                              SvgPicture.asset("assets/images/caret_right.svg"),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 16,
                        children: [
                          SizedBox(
                            width: 100.w > 1440 ? 65.w : 62.w,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Modify Mapped Channel Executives",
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
                                    BlocBuilder<ModifyCeMappingBloc, ModifyCeMappingState>(
                                      bloc: modifyCeMappingBloc,
                                      builder: (context, state) {
                                        if (state.primaryCeStatus.isLoading || state.primaryCeStatus.isInitial) {
                                          return Container(
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                              height: 120,
                                              width: 65.w,
                                              child: const Center(child: SmallCircularLoader()));
                                        }

                                        if (state.primaryCeStatus.isError) {
                                          return SizedBox(
                                              height: 100,
                                              child: Center(
                                                  child: Text(
                                                state.errorMsg,
                                                maxLines: 10,
                                              )));
                                        }

                                        if (state.primaryCeStatus.isSuccess) {
                                          if (state.modifyCeMappingPrimaryCeEntity == null) {
                                            return const NoDataFoundWrapper();
                                          }
                                          return ModifyCePrimaryCardWidget(
                                              width: 65.w,
                                              isNavigateDisable: true,
                                              model: state.modifyCeMappingPrimaryCeEntity!.primaryCe,
                                              modifyCeMappingBloc: modifyCeMappingBloc);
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
                                            FilterButtonWidget(
                                                filterCount: 0,
                                                onTap: () {
                                                  // modifyCeMappingBloc.add(const ModifyCeMappingFilterDefaultValueEvent());
                                                  // showDialog(
                                                  //   context: context,
                                                  //   barrierDismissible: true, // close when tapped outside
                                                  //   builder: (BuildContext context) {
                                                  //     return AlertDialog(
                                                  //       contentPadding: EdgeInsets.zero,
                                                  //       backgroundColor: ColorWrapper.whiteColor,
                                                  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                  //       content: BlocProvider.value(
                                                  //         value: ModifyCeMappingBloc,
                                                  //         child: BlocBuilder<ModifyCeMappingBloc, ModifyCeMappingState>(
                                                  //           builder: (context, state) {
                                                  //             return FilterCardWidget(
                                                  //                 selectedFilterTab: state.selectedFilterTab,
                                                  //                 onFilterTap: (value) {
                                                  //                   ModifyCeMappingBloc.add(ModifyCeMappingFilterTabEvent(selectedTab: value));
                                                  //                 },
                                                  //                 widgets: filterWidgets,
                                                  //                 onSelectTap: () {
                                                  //                   Navigator.pop(context);
                                                  //                   ModifyCeMappingBloc.add(ModifyCeMappingFilterApplyEvent(
                                                  //                       searchTerm: ModifyCeMappingBloc.searchController.value!.text));
                                                  //                 },
                                                  //                 isSelectDisabled: false,
                                                  //                 onClearTap: () {
                                                  //                   ModifyCeMappingBloc.add(const ModifyCeMappingFilterClearEvent());
                                                  //                 },
                                                  //                 filterAppliedCount: 0);
                                                  //           },
                                                  //         ),
                                                  //         // child: ModifyCeMappingFilterWidget(
                                                  //         //   ModifyCeMappingBloc: ModifyCeMappingBloc,
                                                  //         // ),
                                                  //       ),
                                                  //     );
                                                  //   },
                                                  // );
                                                }),
                                            const Gap(16),
                                            BlocBuilder<ModifyCeMappingBloc, ModifyCeMappingState>(
                                              bloc: modifyCeMappingBloc,
                                              builder: (context, state) {
                                                return ValueListenableBuilder(
                                                    valueListenable: modifyCeMappingBloc.searchController,
                                                    builder: (context, selectedCeLocalValue, child) {
                                                      return AutocompleteTextFieldWrapper(
                                                          inputFormatters: [],
                                                          // suffixWidget: state.galleryImageListStatus.isLoading ||
                                                          //     state.galleryImageListStatus.isInitial
                                                          //     ? const Center(child: SmallCircularLoader())
                                                          //     : null,
                                                          items: state.searchList.map((item) {
                                                            return DropdownModel(title: item, value: item);
                                                          }).toList(),
                                                          onChanged: (value) {
                                                            modifyCeMappingBloc.searchController.value!.text = value.value;
                                                            modifyCeMappingBloc.add(ModifyCeMappingFilterApplyEvent(searchTerm: value.value));
                                                          },
                                                          onFieldSubmitted: (value) {
                                                            modifyCeMappingBloc.searchController.value!.text = value;
                                                            modifyCeMappingBloc.add(ModifyCeMappingFilterApplyEvent(searchTerm: value));
                                                          },
                                                          controller: selectedCeLocalValue!);
                                                    });
                                              },
                                            )
                                          ],
                                        ),
                                        const Gap(16),
                                        BlocBuilder<ModifyCeMappingBloc, ModifyCeMappingState>(
                                          bloc: modifyCeMappingBloc,
                                          builder: (context, state) {
                                            return ValueListenableBuilder(
                                                valueListenable: modifyCeMappingBloc.selectedDropdownCe,
                                                builder: (context, selectedCeLocalValue, child) {
                                                  return WebDropdown2Wrapper(
                                                    width: 300,
                                                    dropdownBgColor: ColorWrapper.whiteColor,
                                                    boxConstraints: const BoxConstraints(
                                                      minWidth: 300,
                                                      maxWidth: 300,
                                                    ),
                                                    value: selectedCeLocalValue,
                                                    hintText: "Select assigned CE",
                                                    items: [
                                                      // ✅ Add default "Select" at the top
                                                      DropdownMenuItem(
                                                        value: null, // or "", depending on your logic
                                                        child: Text(
                                                          "Select assigned CE",
                                                          maxLines: 1,
                                                          style: TextStyleWrapper.textStyle400(
                                                            color: ColorWrapper.onLayerTertiary,
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                      ),
                                                      // existing items
                                                      ...state.groupByCes.map((item) {
                                                        return DropdownMenuItem(
                                                          value: item.name,
                                                          child: Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                children: [
                                                                  SvgPicture.asset(
                                                                    selectedCeLocalValue == item.name
                                                                        ? "assets/images/radio_selected_icon.svg"
                                                                        : "assets/images/radio_unselected_icon.svg",
                                                                  ),
                                                                  const Gap(4),
                                                                  SizedBox(
                                                                    child: Text(
                                                                      item.name,
                                                                      maxLines: 1,
                                                                      style: TextStyleWrapper.textStyle600(
                                                                        color: ColorWrapper.onLayerPrimary,
                                                                        fontSize: 14,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              const Gap(4),
                                                              Text(
                                                                item.count.toString(),
                                                                maxLines: 1,
                                                                style: TextStyleWrapper.textStyle600(
                                                                  color: ColorWrapper.onLayerPrimary,
                                                                  fontSize: 14,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      }),
                                                    ],
                                                    onChanged: (value) {
                                                      // modifyCeMappingBloc.selectedDropdownCe.value = value;
                                                      // modifyCeMappingBloc.add(ModifyCeMappingFilterApplyEvent(
                                                      //     searchTerm: ModifyCeMappingBloc.searchController.value!.text));
                                                    },
                                                  );
                                                });
                                          },
                                        ),
                                      ],
                                    ),
                                    const Gap(8),
                                    ModifyCeMappingTableWidget(
                                      modifyCeMappingBloc: modifyCeMappingBloc,
                                      userId: userId,
                                    )
                                  ],
                                ))),
                              ],
                            ),
                          ),
                          Expanded(
                            child: ModifyMappingSecondaryCeWidget(modifyCeMappingBloc: modifyCeMappingBloc),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
