import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';

class TicketDetailsAllocationWidget extends StatelessWidget {
  const TicketDetailsAllocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100.w,
      // padding: const EdgeInsets.all(16),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(8),
      // ),
      child: BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
        builder: (context, state) {
          if (state.allocationStatus.isLoading ||
              state.allocationStatus.isInitial) {
            return const SizedBox(
                height: 100, child: Center(child: SmallCircularLoader()));
          }

          if (state.allocationStatus.isError) {
            return SizedBox(
                height: 100,
                child: Center(
                    child: Text(
                  state.errorMsg,
                  maxLines: 10,
                )));
          }

          if (state.allocationStatus.isSuccess) {
            if (state.ticketDetailsAllocationEntity!.ticketAllocation.isEmpty) {
              return const NoDataFoundWidget();
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: state.ticketDetailsAllocationEntity!.ticketAllocation
                  .map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.date,
                        style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.onLayerPrimary, fontSize: 16),
                      ),
                      const Gap(8),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: item.allocations.map((allocation) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: [
                                      Container(
                                        width: 14,
                                        height: 14,
                                        // margin: const EdgeInsets.only(top: 8),
                                        decoration: BoxDecoration(
                                            color: ColorWrapper.onLayerSuccess,
                                            borderRadius:
                                                BorderRadius.circular(7)),
                                      ),
                                      item.allocations.length > 1 &&
                                              item.allocations
                                                      .indexOf(allocation) !=
                                                  item.allocations.length - 1
                                          ? Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 2),
                                              color:
                                                  ColorWrapper.onLayerSuccess,
                                              width: 5,
                                              height: 70,
                                            )
                                          : const Gap(0),
                                    ],
                                  ),
                                  const Gap(16),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          allocation.finalAllocationType,
                                          style: TextStyleWrapper.textStyle600(
                                              height: 1,
                                              color:
                                                  ColorWrapper.onLayerPrimary,
                                              fontSize: 16),
                                        ),
                                        const Gap(2),
                                        Text(
                                          allocation.followUp,
                                          style: TextStyleWrapper.textStyle400(
                                              color:
                                                  ColorWrapper.onLayerTertiary,
                                              fontSize: 15),
                                        ),
                                        const Gap(2),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Text(
                                                  "Done ",
                                                  style: TextStyleWrapper
                                                      .textStyle400(
                                                          color: ColorWrapper
                                                              .chartBlue,
                                                          fontSize: 14),
                                                ),
                                                const Gap(2),
                                                Text(
                                                  "by ",
                                                  style: TextStyleWrapper
                                                      .textStyle400(
                                                          color: ColorWrapper
                                                              .onLayerTertiary,
                                                          fontSize: 14),
                                                ),
                                                const Gap(2),
                                                Text(
                                                  allocation.allocationOwner,
                                                  style: TextStyleWrapper
                                                      .textStyle400(
                                                          color: ColorWrapper
                                                              .onLayerPrimary,
                                                          fontSize: 14),
                                                ),
                                              ],
                                            ),
                                            const Gap(16),
                                            Text(
                                              allocation.createdDate,
                                              style:
                                                  TextStyleWrapper.textStyle400(
                                                      color: ColorWrapper
                                                          .onLayerTertiary,
                                                      fontSize: 12),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      )
                    ],
                  ),
                );
              }).toList(),
            );
          }
          return const Gap(0);
        },
      ),
    );
  }
}
