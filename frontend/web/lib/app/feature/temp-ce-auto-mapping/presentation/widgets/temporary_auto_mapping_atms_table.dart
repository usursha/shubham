import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_atm.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/widgets/temporary_auto_mapping_preview.dart';

import '../../../../core/models/mapping_preview_model.dart';
import '../../../common_widgets/ce_mapping_preview_widget.dart';
import '../../domain/entities/temporary_auto_mapping_on_leave_ce.dart';
import '../bloc/model/temprary_auto_mapping_filter_selections.dart';

class TemporaryAutoMappingATMsTable extends StatelessWidget {
  final String onLeaveCEUserName;
  const TemporaryAutoMappingATMsTable({super.key, required this.onLeaveCEUserName});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
      builder: (context, state) {
        if (state.atmsLoadingStatus.isLoading || state.atmsLoadingStatus.isInitial) {
          return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              width: 65.w,
              child: const Center(child: SmallCircularLoader()));
        }

        if (state.atmsLoadingStatus.isError) {
          return SizedBox(
              height: 100,
              child: Center(
                  child: Text(
                state.errorMessage ?? '',
                maxLines: 10,
              )));
        }

        if (state.atmsLoadingStatus.isSuccess) {
          if (state.filteredATMs == null || state.filteredATMs!.isEmpty) {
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

          final startIndex = (state.filterSelections.pageNumber - 1) * state.filterSelections.pageSize;
          final endIndex = (startIndex + state.filterSelections.pageSize).clamp(0, state.filteredATMs?.length ?? 0);

          final paginatedATMs =
              startIndex < (state.filteredATMs?.length ?? 0) ? state.filteredATMs!.sublist(startIndex, endIndex) : <TemporaryAutoMappingATM>[];

          return LayoutBuilder(builder: (context, constraints) {
            return DataTableWrapper(
              columns: [
                DataColumnWrapper(
                  child: Text(
                    "Status",
                    maxLines: 2,
                    style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                  ),
                  alignment: Alignment.centerLeft,
                ),
                DataColumnWrapper(
                    child: Text(
                      "ATM ID",
                      maxLines: 1,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    colSpan: 1),
                DataColumnWrapper(
                    child: Text(
                      "Bank Name ",
                      maxLines: 1,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    colSpan: 1),
                DataColumnWrapper(
                    child: Text(
                      "Site Address ",
                      maxLines: 2,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    colSpan: 2),
                DataColumnWrapper(
                    child: Text(
                      "Assigned CE",
                      maxLines: 1,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    colSpan: 1),
                DataColumnWrapper(
                    child: Text(
                      "Dist. From base",
                      maxLines: 1,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    colSpan: 1),
              ],
              rows: (paginatedATMs).map((row) {
                print('ATM Row: ${row.atmCode}, Status: ${row.status}');
                return DataRowWrapper(rows: [
                  DataCellWrapper(
                      child: CheckBoxWrapper(
                        iconHeight: 16,
                        iconWidth: 16,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        title: '',
                        value: row.status,
                        onChanged: (newValue) {
                          print('Checkbox changed for ATM ${row.atmCode}: $newValue');
                          context.read<TemporaryAutoMappingBloc>()
                            ..add(UpdateTemporaryAutoMappingCEATMSelection(
                              value: row.copyWith(status: newValue),
                            ))
                            ..add(UpdateCEListAfterMappingEvent(status: newValue, userName: row.newCeUserName ?? ''));
                        },
                      ),
                      alignment: Alignment.centerLeft),
                  DataCellWrapper(
                    child: Text(
                      row.atmCode,
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                  ),
                  DataCellWrapper(
                    child: Text(
                      row.bankName,
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                  ),
                  DataCellWrapper(
                    child: Text(
                      row.address,
                      maxLines: 2,
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                  ),
                  DataCellWrapper(
                    child: Text(
                      row.newCeUserName.toString(),
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                  ),
                  DataCellWrapper(
                    child: Text(
                      '${row.distance} KM',
                      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                  ),
                ]);
              }).toList(),
              width: 65.w,
              columnHeight: 40,
              rowHeight: 40,
              hidePagePerSize: true,
              tableFooterAction: Row(
                children: [
                  OutlineButtonWrapper(
                    text: "Reset",
                    onTap: () {
                      DialogWrapper.display(
                          context: context,
                          messageType: MessageType.question,
                          title: "Discard and Modify Assign Mode",
                          subTitle: "Are you sure you want to discard all the changes?",
                          submitButtonText: "Yes",
                          onSubmitClick: () {
                            final bloc = context.read<TemporaryAutoMappingBloc>();
                            final updatedState = TemporaryAutoMappingFilterSelections.initial();
                            bloc
                              ..add(UpdateSelectedFiltersEvent(filterSelections: updatedState))
                              ..add(const ResetMappingEvent());
                          },
                          onCancelClick: () {});
                    },
                  ),
                  const Gap(16),
                  ButtonWrapper(text: "Assign", onTap: () => _showCustomDialog(context)),
                ],
              ),
              perPageRecords: state.filterSelections.pageSize,
              onChange: (pageNumber) {
                final bloc = context.read<TemporaryAutoMappingBloc>();
                final updatedState = bloc.state.filterSelections.copyWith(pageNumber: pageNumber);
                bloc
                  ..add(UpdateSelectedFiltersEvent(filterSelections: updatedState))
                  ..add(const GetFilteredAndPaginatedATMsEvent());
              },
              tableRecordsHeight: constraints.maxHeight - 110, //100.w > 1440 ? 480 : 295.px,
              onPerPageChange: (perPage) {
                final bloc = context.read<TemporaryAutoMappingBloc>();
                final updatedState = bloc.state.filterSelections.copyWith(pageNumber: 1, pageSize: perPage);
                bloc
                  ..add(UpdateSelectedFiltersEvent(filterSelections: updatedState))
                  ..add(const GetFilteredAndPaginatedATMsEvent());
              },
              currentPage: state.filterSelections.pageNumber,
              totalRecords: state.filteredATMs?.length ?? 0,
              context: context,
            );
          });
        }
        return const Gap(0);
      },
    );
  }

  void _showCustomDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // rounded corners
          ),
          elevation: 16,
          child: BlocProvider.value(
            value: context.read<TemporaryAutoMappingBloc>(),
            child: BlocConsumer<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
              listener: (_, state) {
                if (state.submitStatus.isSuccess) {
                  Navigator.pop(dialogContext);
                  // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  //   content: Text("Mapping submitted successfully."),
                  //   backgroundColor: ColorWrapper.activeBackgroundColor,
                  // ));
                  final bloc = context.read<TemporaryAutoMappingBloc>();
                  final ceSortList = bloc.getCEsForPreview;
                  String ceNames = '';
                  if (ceSortList.length == 1) {
                    ceNames = ceSortList.first.fullName;
                  } else if (ceSortList.length == 2) {
                    ceNames = '${ceSortList[0].fullName} and ${ceSortList[1].fullName}';
                  } else if (ceSortList.length > 2) {
                    List<TemporaryAutoMappingCESortOption> newListExcludeLast = List.from(ceSortList)..removeLast();
                    ceNames = '${newListExcludeLast.map((e) => e.fullName).toList().join(', ')} and ${ceSortList.last.fullName}';
                  }
                  DialogWrapper.display(
                    context: context,
                    onSubmitClick: () {
                      context.router.back();
                    },
                    onCancelClick: () {
                      AutoRouter.of(context).replaceAll([const HomeRoute()]);
                    },
                    messageType: MessageType.success,
                    title: "Mapping Successful!",
                    submitButtonText: 'Continue Mapping',
                    subTitle:
                        "“${state.onLeaveCE?.fullName}’s” ${state.onLeaveCE?.totalAtms} ATMs have been successfully mapped to $ceNames for ${state.onLeaveCE?.startRange} - ${state.onLeaveCE?.startRange}.",
                    isDismissible: false,
                    child: state.remainingATMCount == 0
                        ? null
                        : Column(
                            children: [
                              const Divider(
                                color: ColorWrapper.borderDefault,
                              ),
                              Text(
                                '“${state.onLeaveCE?.fullName}’s” ${state.remainingATMCount} ATMs are yet to be mapped. Do you want to continue mapping?',
                                maxLines: 100,
                                textAlign: TextAlign.center,
                                style: TextStyleWrapper.textStyle400(
                                  color: ColorWrapper.titleColor,
                                  fontSize: 14.px,
                                ),
                              ),
                            ],
                          ),
                    cancelButtonText: 'Home',
                  );
                } else if (state.submitStatus.isError) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(state.errorMessage ?? "Failed to submit mapping."),
                    backgroundColor: ColorWrapper.controlErrorColor,
                  ));
                }
              },
              builder: (context, state) {
                return CeMappingPreviewWidget(
                  ceMappingPreviewModel: CeMappingPreviewModel(
                      mappedAtm: state.mappedATMCount,
                      totalAtm: state.totalATMCount,
                      ceAtmMappedList: context
                          .read<TemporaryAutoMappingBloc>()
                          .getCEsForPreview
                          .map((e) => CeAtmMappedList(atms: e.assignedATMs.join(', '), ceName: e.fullName, mappedAtmCount: e.mappedCount))
                          .toList()),
                  title: "${state.onLeaveCE?.fullName}’s temporary mapped details",
                  subtitle: "",
                  changeMappingClickEvent: () {
                    Navigator.pop(dialogContext);
                  },
                  leaveDateWidget: _buildCompactDateRangeBadge(),
                  showRemainingATMsCount: true,
                  isLoading: state.submitStatus.isLoading,
                  submitMappingClickEvent: () {
                    // Navigator.pop(dialogContext);
                    if (state.onLeaveCE == null) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text("No CE selected for mapping."),
                        backgroundColor: ColorWrapper.activeBackgroundColor,
                      ));
                      return;
                    }
                    context.read<TemporaryAutoMappingBloc>().add(SubmitCEMappingEvent(
                            requestModel: UseCaseRequestModel(body: {
                          "leaveId": state.onLeaveCE?.leaveId,
                          "mappedType": "1",
                          "mappings": state.atms
                              ?.where((e) => e.status)
                              .map((e) => {"atmCode": e.atmCode, "ceId": state.onLeaveCE?.userId, "tempMappedCeId": e.newCeId})
                              .toList(),
                        })));
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildCompactDateRangeBadge() {
    return BlocSelector<TemporaryAutoMappingBloc, TemporaryAutoMappingState, TemporaryAutoMappingOnLeaveCE?>(
      selector: (state) {
        return state.onLeaveCE;
      },
      builder: (context, ce) {
        if (ce == null) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(right: 20),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFE5E9FF),
              borderRadius: BorderRadius.circular(3),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Text(
              "Date Range: ${ce.startRange} - ${ce.endRange}",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyleWrapper.textStyle600(
                fontSize: 14,
                color: const Color(0xFF004596),
              ),
            ),
          ),
        );
      },
    );
  }
}
