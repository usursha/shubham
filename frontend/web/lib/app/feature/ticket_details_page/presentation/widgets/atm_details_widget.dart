import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';

class AtmDetailsWidget extends StatelessWidget {
  final double width;
  const AtmDetailsWidget({
    super.key,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 220,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "ATM Details",
            style: TextStyleWrapper.textStyle600(
                fontSize: 16, color: ColorWrapper.onLayerPrimary),
          ),
          const Gap(8),
          BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
            builder: (context, state) {
              if (state.atmLocationStatus.isLoading ||
                  state.atmLocationStatus.isInitial) {
                return const SizedBox(
                    height: 150, child: Center(child: SmallCircularLoader()));
              }

              if (state.atmLocationStatus.isError) {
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

              if (state.atmLocationStatus.isSuccess) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 120,
                          child: Text(
                            "ATM ID",
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerTertiary),
                          ),
                        ),
                        Text(
                          " : ",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 15,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                        Flexible(
                          child: Text(
                            state.atmLocationDetailsEntity!
                                .atmLocationResponseModel.atmId,
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        SizedBox(
                          width: 120,
                          child: Text(
                            "Bank",
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerTertiary),
                          ),
                        ),
                        Text(
                          " : ",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 15,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                        Flexible(
                          child: Text(
                            state.atmLocationDetailsEntity!
                                .atmLocationResponseModel.bankName,
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        SizedBox(
                          width: 120,
                          child: Text(
                            "Model",
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerTertiary),
                          ),
                        ),
                        Text(
                          " : ",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 15,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                        Flexible(
                          child: Text(
                            state.atmLocationDetailsEntity!
                                .atmLocationResponseModel.model,
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        SizedBox(
                          width: 120,
                          child: Text(
                            "Warranty",
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerTertiary),
                          ),
                        ),
                        Text(
                          " : ",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 15,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                        Flexible(
                          child: Text(
                            state.atmLocationDetailsEntity!
                                .atmLocationResponseModel.warranty,
                            style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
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
