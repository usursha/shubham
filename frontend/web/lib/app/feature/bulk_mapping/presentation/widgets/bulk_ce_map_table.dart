import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_consumer_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/data_table_widgets/data_table_row_items.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/app/core/models/mapping_preview_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/bloc/bulk_mapping_bloc.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/widgets/bulk_mapping_filter_dialog.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/widgets/mapped_ce_data_tile.dart';
import 'package:ops360/app/feature/common_widgets/ce_mapping_preview_widget.dart';
import 'package:ops360/commons/extensions/int_extension.dart';
import 'package:ops360/commons/extensions/list_extensions.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class BulkCeMapTable extends StatefulWidget {
  const BulkCeMapTable({super.key});

  @override
  State<BulkCeMapTable> createState() => _BulkCeMapTableState();
}

class _BulkCeMapTableState extends State<BulkCeMapTable> {
  final searchController = TextEditingController();

  void _showCustomDialog(
      {required BuildContext context, required CeMappingPreviewModel ceMappingPreviewModel, required String primaryCeName, required bool isLoading}) {
    showDialog(
      context: context,
      barrierDismissible: true, // close when tapped outside
      builder: (BuildContext ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // rounded corners
          ),
          elevation: 16,
          child: BlocProvider.value(
              value: context.read<BulkMappingBloc>(),
              child: CeMappingPreviewWidget(
                ceMappingPreviewModel: ceMappingPreviewModel,
                title: "$primaryCeName’s temporary mapped details",
                subtitle: "",
                changeMappingClickEvent: () {
                  Navigator.pop(ctx);
                },
                submitMappingClickEvent: () {
                  Navigator.pop(ctx);
                  context.read<BulkMappingBloc>().add(BMAssignAtmsEvent(ceMappingPreviewModel: ceMappingPreviewModel));
                },
              )),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Select a CE to map",
            style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
          ),
          const Gap(8),
          Expanded(
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                  color: ColorWrapper.onLayerInverse, borderRadius: BorderRadius.circular(8), border: Border.all(color: ColorWrapper.borderDefault)),
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
                            customStatusExtractor: (state) => state.bulkUserListStatus,
                            onSuccess: (context, state) {
                              return ListView.separated(
                                itemCount: state.bulkUserList.length,
                                shrinkWrap: true,
                                physics: const ClampingScrollPhysics(),
                                separatorBuilder: (context, index) => Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: ColorWrapper.borderDefault,
                                ),
                                itemBuilder: (context, index) {
                                  return BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
                                    customStatusExtractor: (state) => state.selectCeStatus,
                                    overrideBuild: (context, state) {
                                      return MappedCeDataTile(
                                        userDetails: state.bulkUserList[index],
                                        value: state.bulkUserList[index],
                                        groupValue: state.selectedCe,
                                        onTap: (value) {
                                          context.read<BulkMappingBloc>().add(BMSelectCeEvent(value));
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Expanded(
                            flex: 2,
                            child: LayoutBuilder(builder: (context, constraints) {
                              return Padding(
                                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                                child: Column(
                                  children: [
                                    Row(
                                      spacing: 8,
                                      children: [
                                        BlocBuilder<BulkMappingBloc, BulkMappingState>(
                                          builder: (context, state) {
                                            return FilterButtonWidget(
                                              filterCount: state.filterVars.appliedFilterCount,
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (ctx) {
                                                    return AlertDialog(
                                                      contentPadding: EdgeInsets.zero,
                                                      backgroundColor: ColorWrapper.whiteColor,
                                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                                      content: BlocProvider.value(
                                                        value: context.read<BulkMappingBloc>(),
                                                        child: BulkMappingFilterDialogWidget(
                                                          filterVarsTemp: state.filterVars.copyWith(),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          },
                                        ),
                                        BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
                                          customStatusExtractor: (state) => state.unMappedAtmListStatus,
                                          overrideBuild: (context, state) {
                                            return AutocompleteTextFieldWrapper(
                                                inputFormatters: [],
                                                suffixWidget: state.unMappedAtmListStatus.isLoading || state.unMappedAtmListStatus.isInitial
                                                    ? const Center(child: SmallCircularLoader())
                                                    : null,
                                                items: state.filteredUnMappedAtmList.map((e) {
                                                  return DropdownModel(title: e.atmCode, value: e.atmCode);
                                                }).toList(),
                                                onChanged: (value) {
                                                  searchController.text = value.value;
                                                  context.read<BulkMappingBloc>().add(BMSearchAndFilterAtmsEvent(search: searchController.text));
                                                },
                                                onFieldSubmitted: (value) {
                                                  searchController.text = value;
                                                  context.read<BulkMappingBloc>().add(BMSearchAndFilterAtmsEvent(search: searchController.text));
                                                },
                                                controller: searchController);
                                          },
                                        )
                                      ],
                                    ),
                                    Gap(8),
                                    BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
                                      customStatusExtractor: (state) => state.unMappedAtmListStatus,
                                      buildWhen: (previous, current) =>
                                          previous.unMappedAtmListStatus != current.unMappedAtmListStatus ||
                                          previous.selectCeStatus != current.selectCeStatus,
                                      onSuccess: (context, state) {
                                        var isDisabled = state.selectedCe == null;
                                        return DataTableWrapper(
                                            columns: [
                                              DataColumnWrapper(
                                                child: GestureDetector(
                                                  onTap: isDisabled
                                                      ? null
                                                      : () {
                                                          if (state.isClearAll) {
                                                            // If all selectable items are already selected, unselect all
                                                            for (var atm in state.filteredUnMappedAtmList) {
                                                              if (atm.isSelected!.value && atm.assignedCe == state.selectedCe!.fullName) {
                                                                atm.isSelected!.value = false;
                                                                atm.assignedCe = "";
                                                              }
                                                            }
                                                            setState(() {
                                                              state.selectedCe!.atmList!.value = [];
                                                            });
                                                          } else {
                                                            // Otherwise, select all selectable items
                                                            List<UnMappedAtmModel> atmList = state.selectedCe!.atmList!.value;
                                                            for (var atm in state.filteredUnMappedAtmList) {
                                                              if (atm.isSelected?.value == false) {
                                                                atm.isSelected!.value = true;
                                                                atm.assignedCe = state.selectedCe!.fullName;
                                                                atmList.add(atm);
                                                                if (state.selectedCe?.noRemainingAtmLeft ?? false) break;
                                                              }
                                                            }
                                                            setState(() {
                                                              state.selectedCe!.atmList!.value = atmList;
                                                            });
                                                          }

                                                          context.read<BulkMappingBloc>().add(const BMSetPreviewCeMappingEvent());

                                                          print("Select All tapped");
                                                        },
                                                  child: Text(
                                                    state.isClearAll ? "Clear All" : "Select All",
                                                    maxLines: 2,
                                                    style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                  ),
                                                ),
                                                colSpan: 19,
                                              ),
                                              DataColumnWrapper(
                                                colSpan: 30,
                                                child: Text(
                                                  "ATM ID",
                                                  maxLines: 2,
                                                  style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                ),
                                              ),
                                              DataColumnWrapper(
                                                colSpan: 30,
                                                child: Text(
                                                  "Bank Name",
                                                  maxLines: 2,
                                                  style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                ),
                                              ),
                                              DataColumnWrapper(
                                                colSpan: 50,
                                                child: Text(
                                                  "Site Address",
                                                  maxLines: 1,
                                                  style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                ),
                                              ),
                                              DataColumnWrapper(
                                                colSpan: 46,
                                                child: Text(
                                                  "Assigned CE",
                                                  maxLines: 2,
                                                  style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                ),
                                              ),
                                              DataColumnWrapper(
                                                colSpan: 33,
                                                child: Text(
                                                  "Dist. From base",
                                                  maxLines: 2,
                                                  style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                                                ),
                                              ),
                                            ],
                                            rows: state.filteredUnMappedAtmList.map((atm) {
                                              var isItemDisabled = (atm.isSelected!.value && atm.assignedCe != state.selectedCe?.fullName) ||
                                                  (state.selectedCe?.noRemainingAtmLeft ?? false) && !atm.isSelected!.value ||
                                                  isDisabled;
                                              return DataRowWrapper(
                                                isDisable: isItemDisabled,
                                                rows: [
                                                  DataCellWrapper(
                                                      child: ValueListenableBuilder(
                                                          valueListenable: atm.isSelected!,
                                                          builder: (context, isSelected, child) {
                                                            return DTRowCheckBoxItem(
                                                                isDisabled: isItemDisabled,
                                                                value: isSelected,
                                                                onChanged: (value) {
                                                                  if (state.selectedCe!.remaining <= 0 && value) {
                                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                                      SnackBar(
                                                                        content: Text('No More ATMs can be assigned to this CE.'),
                                                                      ),
                                                                    );
                                                                    return; // Exit early if no remaining ATMs
                                                                  }
                                                                  // Toggle checkbox state
                                                                  atm.isSelected!.value = !atm.isSelected!.value;

                                                                  // Get the current ATM list for selected CE
                                                                  if (state.selectedCe != null && state.bulkUserList.isNotEmpty) {
                                                                    // var selectedCeDetails =
                                                                    //     state.bulkUserList.firstWhere((e) => e.userId == state.selectedCe!);
                                                                    List<UnMappedAtmModel> atmList = List.from(state.selectedCe!.atmList!.value);

                                                                    // Check if ATM already exists in list
                                                                    bool atmExists = atmList.any((element) => element.atmCode == atm.atmCode);

                                                                    if (atm.isSelected!.value) {
                                                                      // Add ATM if checked and not present
                                                                      if (!atmExists) {
                                                                        atmList.add(atm.copyWith(assignedCe: state.selectedCe!.fullName));
                                                                        setState(() {
                                                                          atm.assignedCe = state.selectedCe!.fullName;
                                                                        });
                                                                      }
                                                                    } else {
                                                                      // Remove ATM if unchecked and present
                                                                      if (atmExists) {
                                                                        atmList.removeWhere((element) => element.atmCode == atm.atmCode);
                                                                        setState(() {
                                                                          atm.assignedCe = "";
                                                                        });
                                                                      }
                                                                    }

                                                                    // Update the ATM list
                                                                    state.selectedCe!.atmList!.value = atmList;

                                                                    /// update the preview model
                                                                    context.read<BulkMappingBloc>().add(const BMSetPreviewCeMappingEvent());

                                                                    print("selected ce ${state.selectedCe!.userName}");
                                                                    print(
                                                                        "selected ce ${state.selectedCe!.atmList!.value.map((e) => e.atmCode).toList()}");
                                                                  }
                                                                });
                                                          }),
                                                      alignment: Alignment.centerLeft),
                                                  DataCellWrapper(
                                                    child: DTRowStringItem(
                                                      title: atm.atmCode,
                                                    ),
                                                  ),
                                                  DataCellWrapper(
                                                    child: DTRowStringItem(
                                                      title: atm.bankName,
                                                    ),
                                                  ),
                                                  DataCellWrapper(
                                                    child: DTRowStringItem(
                                                      title: atm.address,
                                                      maxLines: 1,
                                                    ),
                                                  ),
                                                  DataCellWrapper(
                                                    child: DTRowStringItem(
                                                      title: atm.assignedCe,
                                                    ),
                                                  ),
                                                  DataCellWrapper(
                                                    child: DTRowStringItem(
                                                      title: atm.distanceFromBase,
                                                    ),
                                                    alignment: Alignment.center,
                                                  ),
                                                ],
                                              );
                                            }).toList(),
                                            columnHeight: 38,
                                            tableRecordsHeight: constraints.maxHeight - 12 - 8 - 40 - 47,
                                            width: constraints.maxWidth - 24,
                                            hideFooter: true,
                                            onChange: (pageNumber) {},
                                            onPerPageChange: (perPage) {},
                                            perPageRecords: state.filteredUnMappedAtmList.length,
                                            currentPage: 1,
                                            totalRecords: state.filteredUnMappedAtmList.length,
                                            context: context);
                                      },
                                    ),
                                  ],
                                ),
                              );
                            })),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                    decoration:
                        const BoxDecoration(color: ColorWrapper.layerLevel1, border: Border(top: BorderSide(color: ColorWrapper.borderDefault))),
                    child: Row(
                      spacing: 16,
                      children: [
                        Expanded(
                          child: BlocBuilder<BulkMappingBloc, BulkMappingState>(
                            // selector: (state) => state.totalCeMappedCount,
                            builder: (context, state) {
                              return Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                        text: 'Total CE’s Mapped : ',
                                        style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                    TextSpan(
                                        text: state.totalCeMappedCount.toNaIfEmptyOrNull,
                                        style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        OutlineButtonWrapper(
                          text: "Reset",
                          isDisable: true,
                          borderColor: ColorWrapper.onLayerSecondary,
                          onTap: () {},
                        ),
                        BlocConsumerWrapper<BulkMappingBloc, BulkMappingState>(
                          listener: (context, state) {
                            if (state.isAssignSuccess) {
                              DialogWrapper.display(
                                context: context,
                                title: "Mapping Successful!",
                                subTitle:
                                    "${state.exitedCeDetailsModel!.fullName}’s ${state.ceMappingPreviewModel!.mappedAtm} ATMs have been successfully mapped to ${state.ceMappingPreviewModel!.ceAtmMappedList.map<String>(
                                          (e) => e.ceName,
                                        ).toList().joinWithAnd()} for ${state.exitedCeDetailsModel!.startRange} - ${state.exitedCeDetailsModel!.endRange} duration.",
                                cancelButtonText: "",
                                submitButtonText: "Mapping Successful!",
                                messageType: MessageType.success,
                                onSubmitClick: () {},
                                onCancelClick: () {},
                              );
                            }
                          },
                          customStatusExtractor: (state) => state.ceMappingPreviewStatus,
                          overrideBuild: (context, state) {
                            return ButtonWrapper(
                              isDisable: false,
                              onTap: () {
                                _showCustomDialog(
                                    context: context,
                                    ceMappingPreviewModel: state.ceMappingPreviewModel!,
                                    primaryCeName: state.exitedCeDetailsModel!.fullName,
                                    isLoading: state.ceMappingPreviewStatus.isLoading || state.ceMappingPreviewStatus.isInitial);
                              },
                              text: 'Assign',
                            );
                          },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
