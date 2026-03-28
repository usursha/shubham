import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';

class TicketDetailsWidget extends StatelessWidget {
  final TicketDetailsBloc ticketDetailsBloc;
  const TicketDetailsWidget({super.key, required this.ticketDetailsBloc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
        bloc: ticketDetailsBloc,
        builder: (context, state) {
          print("TicketDetailsWidget ${state.status}");
          if (state.status.isLoading || state.status.isInitial) {
            return const SizedBox(
                height: 100, child: Center(child: SmallCircularLoader()));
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
            TicketDetailsResponseModel ticket =
                state.ticketDetailsEntity!.ticketDetailsResponseModel;
            Color statusTextColor = ColorWrapper.onLayerSuccess;
            Color statusBgColor = ColorWrapper.layerSuccess;
            Color himsStatusTextColor = ColorWrapper.onLayerSuccess;
            Color himsStatusBgColor = ColorWrapper.layerSuccess;
            if (ticket.ticketType.toLowerCase() == "down") {
              himsStatusTextColor = ColorWrapper.onLayerDanger;
              himsStatusBgColor = ColorWrapper.layerDanger;
            } else if (ticket.ticketType.toUpperCase() == "ADHOC") {
              himsStatusTextColor = const Color(0xFF1FB1FF);
              himsStatusBgColor = const Color(0xFFDAF2FF);
            } else if (ticket.ticketType.toLowerCase() == "site audit") {
              himsStatusTextColor = const Color(0xFF737373);
              himsStatusBgColor = const Color(0xFFEFEFEF);
            } else if (ticket.ticketType.toLowerCase() == "incident") {
              himsStatusTextColor = ColorWrapper.layerWarning;
              himsStatusBgColor = ColorWrapper.onLayerWarning;
            }
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset("assets/images/unflag_icon.svg"),
                        const Gap(8),
                        Text(
                          ticket.ticketNumber ?? "",
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 15, color: ColorWrapper.onLayerPrimary),
                        ),
                        const Gap(16),
                        Container(
                          decoration: BoxDecoration(
                            color: statusBgColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          child: Text(
                            ticket.status ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 15, color: statusTextColor),
                          ),
                        ),
                        const Gap(8),
                        ticket.ticketType.isEmpty
                            ? const Gap(0)
                            : Container(
                                decoration: BoxDecoration(
                                  color: himsStatusBgColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 8),
                                child: Text(
                                  ticket.ticketType ?? "",
                                  style: TextStyleWrapper.textStyle600(
                                      fontSize: 15, color: himsStatusTextColor),
                                ),
                              ),
                        const Gap(16),
                        if (ticket.downHrs != null &&
                            ticket.downHrs!.isNotEmpty)
                          Row(
                            children: [
                              SvgPicture.asset(
                                  "assets/images/down_time_icon.svg"),
                              const Gap(4),
                              Text(
                                ticket.downHrs ?? "",
                                style: TextStyleWrapper.textStyle600(
                                    fontSize: 12,
                                    color: ColorWrapper.onLayerWarning),
                              ),
                            ],
                          ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Created On  :",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 14,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                        const Gap(4),
                        Text(
                          ticket.createdOn ?? "",
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 14, color: ColorWrapper.onLayerPrimary),
                        ),
                      ],
                    )
                  ],
                ),
                const Gap(8),
                const Divider(
                  color: ColorWrapper.borderDefault,
                ),
                const Gap(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 30.w,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              "CE Name",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          SizedBox(
                            child: Text(
                              ":",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          Text(
                            ticket.ceName ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 30.w,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              "Latest ETA",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          SizedBox(
                            child: Text(
                              ":",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          Text(
                            ticket.latestEtaDateTime ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Gap(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 30.w,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              "Owner",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          SizedBox(
                            child: Text(
                              ":",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          Text(
                            ticket.owner ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 30.w,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              "Vendor",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          SizedBox(
                            child: Text(
                              ":",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          Text(
                            ticket.vendor ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 30.w,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              "Sub Call Type",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          SizedBox(
                            child: Text(
                              ":",
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerTertiary),
                            ),
                          ),
                          const Gap(4),
                          Text(
                            ticket.subcalltype ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                const Gap(8),
                SizedBox(
                  width: 100.w,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 82,
                        child: Text(
                          "Remark",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 14,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                      ),
                      const Gap(4),
                      SizedBox(
                        child: Text(
                          ":",
                          style: TextStyleWrapper.textStyle400(
                              fontSize: 14,
                              color: ColorWrapper.onLayerTertiary),
                        ),
                      ),
                      const Gap(4),
                      Flexible(
                        child: Text(
                          ticket.internalRemarks ?? "",
                          maxLines: 5,
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 14, color: ColorWrapper.onLayerPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          return const Gap(0);
        },
      ),
    );
  }
}
