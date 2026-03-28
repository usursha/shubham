import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/rotating_image_wrapper/rotating_image_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/widgets/downtime_counter_widget.dart';

class DownTimeWidget extends StatelessWidget {
  const DownTimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 308,
      height: 230,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Down Time",
            style: TextStyleWrapper.textStyle600(
                fontSize: 16, color: ColorWrapper.onLayerPrimary),
          ),
          const Gap(4),
          BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
            builder: (context, state) {
              if (state.downTimeStatus.isLoading ||
                  state.downTimeStatus.isInitial) {
                return const SizedBox(
                    height: 150, child: Center(child: SmallCircularLoader()));
              }

              if (state.downTimeStatus.isError) {
                return SizedBox(
                    height: 170,
                    child: state.errorMsg.isEmpty
                        ? const NoDataFoundWidget()
                        : Center(
                            child: Text(
                            state.errorMsg,
                            maxLines: 10,
                          )));
              }

              if (state.downTimeStatus.isSuccess) {
                return Column(
                  children: [
                    DowntimeCounterWidget(
                        createdDate: state.ticketDetailsDowntimeEntity!
                            .ticketDetailsDownTimeResponseModel.createdDate),
                    const Gap(16),
                    const Center(
                      child: RotatingImageWrapper(
                          isClockWiseRotation: true,
                          size: 120,
                          image: AssetImage("assets/clock_chart/chart.png")),
                    )
                  ],
                );
              }
              return const Gap(0);
            },
          ),
        ],
      ),
    );
  }
}
