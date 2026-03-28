import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ticket_history_page/data/models/ticket_history_response_model.dart';

class TicketHistoryGridItemWidget extends StatelessWidget {
  final TicketHistoryData ticket;
  const TicketHistoryGridItemWidget({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    Color statusTextColor = ColorWrapper.onLayerSuccess;
    Color statusBgColor = ColorWrapper.layerSuccess;
    Color himsStatusTextColor = ColorWrapper.onLayerSuccess;
    Color himsStatusBgColor = ColorWrapper.layerSuccess;
    if (ticket.himsTicketStatus!.toLowerCase() == "down") {
      himsStatusTextColor = ColorWrapper.onLayerDanger;
      himsStatusBgColor = ColorWrapper.layerDanger;
    } else if (ticket.himsTicketStatus!.toUpperCase() == "ADHOC") {
      himsStatusTextColor = const Color(0xFF1FB1FF);
      himsStatusBgColor = const Color(0xFFDAF2FF);
    } else if (ticket.himsTicketStatus!.toLowerCase() == "site audit") {
      himsStatusTextColor = const Color(0xFF737373);
      himsStatusBgColor = const Color(0xFFEFEFEF);
    } else if (ticket.himsTicketStatus!.toLowerCase() == "incident") {
      himsStatusTextColor = ColorWrapper.layerWarning;
      himsStatusBgColor = ColorWrapper.onLayerWarning;
    }
    return Container(
      width: 50.w - 50,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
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
                ],
              ),
              Row(
                children: [
                  const Gap(16),
                  if (ticket.downtimeInMins != null &&
                      ticket.downtimeInMins!.isNotEmpty)
                    Row(
                      children: [
                        SvgPicture.asset("assets/images/down_time_icon.svg"),
                        const Gap(4),
                        Text(
                          ticket.downtimeInMins ?? "",
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 12, color: ColorWrapper.onLayerWarning),
                        ),
                      ],
                    ),
                  const Gap(16),
                  Container(
                    decoration: BoxDecoration(
                      color: statusBgColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: Text(
                      ticket.status ?? "",
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 15, color: statusTextColor),
                    ),
                  ),
                  const Gap(8),
                  Container(
                    decoration: BoxDecoration(
                      color: himsStatusBgColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    child: Text(
                      ticket.status ?? "",
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 15, color: himsStatusTextColor),
                    ),
                  ),
                ],
              ),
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
                width: 20.w,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 82,
                      child: Text(
                        "CE Name",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    SizedBox(
                      child: Text(
                        ":",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    Text(
                      ticket.ceName ?? "",
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 14, color: ColorWrapper.onLayerPrimary),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 20.w,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 82,
                      child: Text(
                        "Latest ETA",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    SizedBox(
                      child: Text(
                        ":",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    Text(
                      ticket.etaDateTime ?? "",
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 14, color: ColorWrapper.onLayerPrimary),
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
                width: 20.w,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 82,
                      child: Text(
                        "Owner",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    SizedBox(
                      child: Text(
                        ":",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    Text(
                      ticket.owner ?? "",
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 14, color: ColorWrapper.onLayerPrimary),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 20.w,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 82,
                      child: Text(
                        "Vendor",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    SizedBox(
                      child: Text(
                        ":",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 14, color: ColorWrapper.onLayerTertiary),
                      ),
                    ),
                    const Gap(4),
                    Text(
                      ticket.vendor ?? "",
                      style: TextStyleWrapper.textStyle600(
                          fontSize: 14, color: ColorWrapper.onLayerPrimary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(8),
          SizedBox(
            width: 20.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 82,
                  child: Text(
                    "Sub Call Type",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 14, color: ColorWrapper.onLayerTertiary),
                  ),
                ),
                const Gap(4),
                SizedBox(
                  child: Text(
                    ":",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 14, color: ColorWrapper.onLayerTertiary),
                  ),
                ),
                const Gap(4),
                Text(
                  ticket.subCallType ?? "",
                  style: TextStyleWrapper.textStyle600(
                      fontSize: 14, color: ColorWrapper.onLayerPrimary),
                ),
              ],
            ),
          ),
          const Gap(8),
          SizedBox(
            width: 45.w,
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
                        fontSize: 14, color: ColorWrapper.onLayerTertiary),
                  ),
                ),
                const Gap(4),
                SizedBox(
                  child: Text(
                    ":",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 14, color: ColorWrapper.onLayerTertiary),
                  ),
                ),
                const Gap(4),
                Flexible(
                  child: Text(
                    ticket.customerRemark ?? "",
                    maxLines: 5,
                    style: TextStyleWrapper.textStyle600(
                        fontSize: 14, color: ColorWrapper.onLayerPrimary),
                  ),
                ),
              ],
            ),
          ),
          const Gap(8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Created On  :",
                style: TextStyleWrapper.textStyle400(
                    fontSize: 14, color: ColorWrapper.onLayerTertiary),
              ),
              const Gap(4),
              Text(
                ticket.createdDate ?? "",
                style: TextStyleWrapper.textStyle600(
                    fontSize: 14, color: ColorWrapper.onLayerPrimary),
              ),
            ],
          ),
          const Gap(8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: ColorWrapper.layerLevel0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                          border: Border(
                              right: BorderSide(
                                  color: ColorWrapper.borderDefault))),
                      width: 20.w,
                      child: Row(
                        children: [
                          SvgPicture.asset("assets/images/site_icon.svg"),
                          const Gap(4),
                          Text(
                            "NA",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                    const Gap(8),
                    SizedBox(
                      width: 20.w,
                      child: Row(
                        children: [
                          SvgPicture.asset("assets/images/atm_icon.svg"),
                          const Gap(4),
                          Text(
                            ticket.equipmentId ?? "",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerPrimary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(
                  color: ColorWrapper.borderDefault,
                ),
                SizedBox(
                  width: 45.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(2),
                        child: SvgPicture.asset("assets/images/map_icon.svg"),
                      ),
                      const Gap(4),
                      Flexible(
                        child: Text(
                          ticket.address ?? "",
                          maxLines: 5,
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 14, color: ColorWrapper.onLayerPrimary),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
