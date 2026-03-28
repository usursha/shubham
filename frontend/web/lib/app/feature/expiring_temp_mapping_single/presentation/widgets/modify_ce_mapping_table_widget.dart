import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/data_table_wrapper/data_table_wrapper.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_framework/app/feature/no_data_found_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/models/mapping_preview_model.dart';
import 'package:ops360/app/feature/common_widgets/ce_mapping_preview_widget.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/modify_ce_mapping/modify_ce_mapping_bloc.dart';

class ModifyCeMappingTableWidget extends StatelessWidget {
  final ModifyCeMappingBloc modifyCeMappingBloc;
  final String userId;

  const ModifyCeMappingTableWidget({super.key, required this.modifyCeMappingBloc, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ModifyCeMappingBloc, ModifyCeMappingState>(
      bloc: modifyCeMappingBloc,
      builder: (context, state) {
        if (state.status.isLoading || state.status.isInitial) {
          return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              height: 100.w > 1440 ? 480 : 230,
              width: 65.w,
              child: const Center(child: SmallCircularLoader()));
        }

        if (state.status.isError) {
          return SizedBox(
              height: 100,
              child: Center(
                  child: Text(
                state.errorMsg,
                maxLines: 10,
              )));
        }

        if (state.status.isSuccess) {
          if (state.modifyCeMappingDataEntity == null || state.modifyCeMappingDataEntity!.data.isEmpty) {
            return SizedBox(height: 100.w > 1440 ? 480 : 230, width: 65.w, child: const NoDataFoundWrapper());
          }
          return DataTableWrapper(
              columns: [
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
                DataColumnWrapper(
                    child: Text(
                      "Status",
                      maxLines: 2,
                      style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                    ),
                    alignment: Alignment.center,
                    colSpan: 1),
              ],
              rows: state.displayRecords.map((row) {
                return DataRowWrapper(
                    onClick: () {
                      if (state.selectedMappingAtm == row.atmCode) {
                        modifyCeMappingBloc.add(ModifyCeMappingSelectAtmForMappingEvent(atmId: "", userId: userId));
                      } else {
                        modifyCeMappingBloc.add(ModifyCeMappingSelectAtmForMappingEvent(atmId: row.atmCode, userId: userId));
                      }
                    },
                    backgroundColor: state.selectedMappingAtm == row.atmCode ? const Color(0xFFE6F7FF) : null,
                    rows: [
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
                          row.tempCeFullName.toString(),
                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                        ),
                      ),
                      DataCellWrapper(
                        child: Text(
                          row.distFromBase.isEmpty ? "0" : "${double.parse(row.distFromBase).toStringAsFixed(2)} km",
                          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
                        ),
                      ),
                      DataCellWrapper(
                          child: SvgPicture.asset(
                            row.status == "1" ? "assets/images/green_tick_icon.svg" : "assets/images/radio_unselected_icon.svg",
                            color: row.status == "1" ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerTertiary,
                          ),
                          alignment: Alignment.center),
                    ]);
              }).toList(),
              width: 65.w,
              columnHeight: 40,
              rowHeight: 40,
              hidePagePerSize: true,
              tableFooterAction: BlocListener<ModifyCeMappingBloc, ModifyCeMappingState>(
                bloc: modifyCeMappingBloc,
                listenWhen: (previous, current) =>
                    previous.mappingPreviewStatus != current.mappingPreviewStatus && current.mappingPreviewStatus == BlocStatus.success,
                listener: (context, state) {
                  if (state.mappingPreviewStatus == BlocStatus.success) {
                    _showCustomDialog(
                        context: context,
                        isLoading: state.mappingSubmitStatus.isLoading,
                        ceMappingPreviewModel: state.ceMappingPreviewModel!,
                        primaryCeName: state.modifyCeMappingPrimaryCeEntity!.primaryCe.ceFullName);
                  }
                },
                child: Row(
                  children: [
                    OutlineButtonWrapper(
                        text: "Reset",
                        onTap: () {
                          // modifyCeMappingBloc.add(CePermanentMappingResetEvent(userId: userId));
                        }),
                    const Gap(16),
                    ButtonWrapper(
                        isLoading: state.mappingPreviewStatus.isLoading,
                        text: "Assign",
                        onTap: () {
                          // if (state.cePermanentMappingDataEntity!.data.where((item) => item.assignedCe.isNotEmpty).isNotEmpty) {
                          //   cePermanentMappingBloc.add(const CePermanentMappingPreviewEvent());
                          // }
                        }),
                  ],
                ),
              ),
              perPageRecords: state.perPageRecords,
              onChange: (pageNumber) {
                // print("onChange pageNumber $pageNumber");
                // modifyCeMappingBloc.add(FilterTableDataEvent(pageNumber: pageNumber));
              },
              tableRecordsHeight: 100.w > 1440 ? 480 : 230,
              onPerPageChange: (perPage) {},
              currentPage: state.pageNumber,
              totalRecords: state.filterRecordsCount,
              context: context);
        }
        return const Gap(0);
      },
    );
  }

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
              value: modifyCeMappingBloc,
              child: BlocBuilder<ModifyCeMappingBloc, ModifyCeMappingState>(
                bloc: modifyCeMappingBloc,
                builder: (blocContext, state) {
                  return CeMappingPreviewWidget(
                    ceMappingPreviewModel: ceMappingPreviewModel,
                    isLoading: state.mappingSubmitStatus.isLoading,
                    title: "Confirm Permanent Mapping!",
                    subtitle: "Are you sure you want to permanently map $primaryCeName‘ ATMs to the below assigned Channel Engineers",
                    changeMappingClickEvent: () {
                      Navigator.pop(ctx);
                    },
                    submitMappingClickEvent: () {
                      modifyCeMappingBloc.add(ModifyCeMappingSubmitEvent(context: context, popupContext: ctx));
                    },
                  );
                },
              )),
        );
      },
    );
  }
}
