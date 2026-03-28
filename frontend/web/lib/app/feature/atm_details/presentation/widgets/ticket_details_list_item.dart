import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/chip_wrapper/chip_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/app_svg_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/card_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/title_value_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/title_wrapper.dart';
import 'package:ops360/commons/images/images.dart';

import '../../domain/entities/ticket_response.dart';

enum TicketView {
  list,
  grid;

  static TicketView fromIndex(int index) {
    return index == 0 ? TicketView.list : TicketView.grid;
  }
}

// class TicketDetailsListItem extends StatelessWidget {
//   const TicketDetailsListItem({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AppCardWrapper(children: [
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               AppSvgWrapper(
//                 Images.flagFilledIcon,
//                 color: ColorWrapper.layerLevel3,
//                 width: 20,
//                 height: 20,
//               ),
//               Gap(8),
//               AppTitleWrapper('2024-5-API-08864858'),
//               Gap(16),
//               ChipWrapper(
//                 text: "Open",
//                 status: ChipStatus.success,
//               ),
//               Gap(8),
//               ChipWrapper(
//                 text: "Down",
//                 status: ChipStatus.danger,
//               ),
//               Gap(16),
//               AppSvgWrapper(
//                 Images.timerFilledIcon,
//                 color: ColorWrapper.onLayerWarning,
//                 width: 16,
//                 height: 16,
//               ),
//               Gap(4),
//               Text(
//                 '2hrs',
//                 style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerWarning),
//               ),
//             ],
//           ),
//           Row(
//             spacing: 16,
//             children: [
//               AppTitleValueWrapper.list(
//                 "Resolved On",
//                 "11 Dec 2024, 11:48 AM",
//                 isExpanded: false,
//                 isEnabled: false,
//               ),
//               AppTitleValueWrapper.list(
//                 "Created On",
//                 "11 Dec 2024, 11:48 AM",
//                 isEnabled: true,
//                 isExpanded: false,
//               ),
//               Row(
//                 children: [
//                   AppSvgWrapper(
//                     Images.checkUpIcon,
//                     height: 16,
//                     width: 16,
//                   ),
//                   Gap(4),
//                   Text(
//                     "1 hr 27 min",
//                     style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerSuccess),
//                   )
//                 ],
//               )
//             ],
//           )
//         ],
//       ),
//       Divider(
//         color: ColorWrapper.borderDefault,
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "CE Name",
//             "Arjun Mehta",
//             isEnabled: true,
//           ),
//           AppTitleValueWrapper.list(
//             "Latest ETA",
//             "11 Dec 2024, 01:00 PM",
//             isEnabled: true,
//           ),
//           Spacer()
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Owner",
//             "SLM",
//             isEnabled: true,
//           ),
//           AppTitleValueWrapper.list(
//             "Vendor",
//             "HCMS",
//             isEnabled: true,
//           ),
//           AppTitleValueWrapper.list(
//             "Sub Call Type",
//             "FLM;PM",
//             isEnabled: true,
//           ),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Remark",
//             "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
//             isEnabled: true,
//           ),
//         ],
//       ),
//     ]);
//   }
// }

// class TicketDetailsGridItem extends StatelessWidget {
//   const TicketDetailsGridItem({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AppCardWrapper(children: [
//       Row(
//         children: [
//           Row(
//             children: [
//               AppSvgWrapper(
//                 Images.flagFilledIcon,
//                 color: ColorWrapper.layerLevel3,
//                 width: 20,
//                 height: 20,
//               ),
//               Gap(8),
//               AppTitleWrapper('2024-5-API-08864858'),
//             ],
//           ),
//           Row(
//             children: [
//               Gap(16),
//               AppSvgWrapper(
//                 Images.timerFilledIcon,
//                 color: ColorWrapper.onLayerWarning,
//                 width: 16,
//                 height: 16,
//               ),
//               Gap(4),
//               Text(
//                 '2hrs',
//                 style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerWarning),
//               ),
//               Gap(16),
//               ChipWrapper(
//                 text: "Open",
//                 status: ChipStatus.success,
//               ),
//               Gap(8),
//               ChipWrapper(
//                 text: "Down",
//                 status: ChipStatus.danger,
//               ),
//             ],
//           )
//         ],
//       ),
//       Divider(
//         color: ColorWrapper.borderDefault,
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "CE Name",
//             "Arjun Mehta",
//             isEnabled: true,
//           ),
//           AppTitleValueWrapper.list(
//             "Latest ETA",
//             "11 Dec 2024, 01:00 PM",
//             isEnabled: true,
//           ),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Owner",
//             "SLM",
//             isEnabled: true,
//           ),
//           AppTitleValueWrapper.list(
//             "Vendor",
//             "HCMS",
//             isEnabled: true,
//           ),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Sub Call Type",
//             "FLM;PM",
//             isEnabled: true,
//           ),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Remark",
//             "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
//             isEnabled: true,
//           ),
//         ],
//       ),
//       Divider(
//         color: ColorWrapper.borderDefault,
//       ),
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           AppTitleValueWrapper.list(
//             "Resolved On",
//             "11 Dec 2024, 11:48 AM",
//             isExpanded: false,
//             isEnabled: false,
//           ),
//           AppTitleValueWrapper.list(
//             "Created On",
//             "11 Dec 2024, 11:48 AM",
//             isEnabled: true,
//             isExpanded: false,
//           ),
//           Row(
//             children: [
//               AppSvgWrapper(
//                 Images.checkUpIcon,
//                 height: 16,
//                 width: 16,
//               ),
//               Gap(4),
//               Text(
//                 "1 hr 27 min",
//                 style: TextStyleWrapper.textStyle600(fontSize: 12, color: ColorWrapper.onLayerSuccess),
//               )
//             ],
//           )
//         ],
//       )
//     ]);
//   }
// }

String displayValue(String? value) {
  return (value == null || value.trim().isEmpty) ? "NA" : value;
}

class TicketDetailsListItem extends StatelessWidget {
  final TicketItem ticket;

  const TicketDetailsListItem({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final bool isClosed = ticket.status.toLowerCase() == "close";

    return AppCardWrapper(children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const AppSvgWrapper(
                Images.flagFilledIcon,
                color: ColorWrapper.layerLevel3,
                width: 20,
                height: 20,
              ),
              const Gap(8),
              AppTitleWrapper(displayValue(ticket.srno)),
              const Gap(16),
              ChipWrapper(
                text: displayValue(ticket.status),
                status: isClosed ? ChipStatus.disabled : ChipStatus.success,
              ),
              if (ticket.atmStatus.toLowerCase() == "down") ...[
                const Gap(8),
                ChipWrapper(
                  text: "Down",
                  status: isClosed ? ChipStatus.disabled : ChipStatus.danger,
                ),
              ],
              const Gap(16),
              const AppSvgWrapper(
                Images.timerFilledIcon,
                color: ColorWrapper.onLayerWarning,
                width: 16,
                height: 16,
              ),
              const Gap(4),
              Text(
                displayValue(ticket.formattedDowntime),
                style: TextStyleWrapper.textStyle600(
                  fontSize: 12,
                  color: ColorWrapper.onLayerWarning,
                ),
              ),
            ],
          ),
          Row(
            spacing: 16,
            children: [
              AppTitleValueWrapper.list(
                "Resolved On",
                displayValue(ticket.completionDateWithTime),
                isExpanded: false,
                isEnabled: false,
              ),
              AppTitleValueWrapper.list(
                "Created On",
                displayValue(ticket.createdDate),
                isEnabled: true,
                isExpanded: false,
              ),
              Row(
                children: [
                  const AppSvgWrapper(
                    Images.checkUpIcon,
                    height: 16,
                    width: 16,
                  ),
                  const Gap(4),
                  Text(
                    "${ticket.ageingDays ?? 'NA'} days",
                    style: TextStyleWrapper.textStyle600(
                      fontSize: 12,
                      color: ColorWrapper.onLayerSuccess,
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
      const Divider(color: ColorWrapper.borderDefault),
      Row(
        children: [
          AppTitleValueWrapper.list("CE Name", displayValue(ticket.ceUserId),
              isEnabled: true),
          AppTitleValueWrapper.list(
              "Latest ETA", displayValue(ticket.etaDateTime),
              isEnabled: true),
          const Spacer(),
        ],
      ),
      Row(
        children: [
          AppTitleValueWrapper.list("Owner", displayValue(ticket.owner),
              isEnabled: true),
          AppTitleValueWrapper.list("Vendor", displayValue(ticket.vendor),
              isEnabled: true),
          AppTitleValueWrapper.list(
              "Sub Call Type", displayValue(ticket.subCallType),
              isEnabled: true),
        ],
      ),
      Row(
        children: [
          AppTitleValueWrapper.list(
            "Remark",
            displayValue(ticket.customerRemark),
            isEnabled: true,
          ),
        ],
      ),
    ]);
  }
}

class TicketDetailsGridItem extends StatelessWidget {
  final TicketItem ticket;

  const TicketDetailsGridItem({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final bool isClosed = ticket.status.toLowerCase() == "close";

    return AppCardWrapper(children: [
      Row(
        children: [
          Row(
            children: [
              const AppSvgWrapper(
                Images.flagFilledIcon,
                color: ColorWrapper.layerLevel3,
                width: 20,
                height: 20,
              ),
              const Gap(8),
              AppTitleWrapper(displayValue(ticket.srno)),
            ],
          ),
          Row(
            children: [
              const Gap(16),
              const AppSvgWrapper(
                Images.timerFilledIcon,
                color: ColorWrapper.onLayerWarning,
                width: 16,
                height: 16,
              ),
              const Gap(4),
              Text(
                displayValue(ticket.formattedDowntime),
                style: TextStyleWrapper.textStyle600(
                  fontSize: 12,
                  color: ColorWrapper.onLayerWarning,
                ),
              ),
              const Gap(16),
              ChipWrapper(
                text: displayValue(ticket.status),
                status: isClosed ? ChipStatus.disabled : ChipStatus.success,
              ),
              if (ticket.atmStatus.toLowerCase() == "down") ...[
                const Gap(8),
                ChipWrapper(
                  text: "Down",
                  status: isClosed ? ChipStatus.disabled : ChipStatus.danger,
                ),
              ],
            ],
          )
        ],
      ),
      const Divider(color: ColorWrapper.borderDefault),
      Row(
        children: [
          AppTitleValueWrapper.list("CE Name", displayValue(ticket.ceUserId),
              isEnabled: true),
          AppTitleValueWrapper.list(
              "Latest ETA", displayValue(ticket.etaDateTime),
              isEnabled: true),
        ],
      ),
      Row(
        children: [
          AppTitleValueWrapper.list("Owner", displayValue(ticket.owner),
              isEnabled: true),
          AppTitleValueWrapper.list("Vendor", displayValue(ticket.vendor),
              isEnabled: true),
        ],
      ),
      Row(
        children: [
          AppTitleValueWrapper.list(
              "Sub Call Type", displayValue(ticket.subCallType),
              isEnabled: true),
        ],
      ),
      Row(
        children: [
          AppTitleValueWrapper.list(
            "Remark",
            displayValue(ticket.customerRemark),
            isEnabled: true,
          ),
        ],
      ),
      const Divider(color: ColorWrapper.borderDefault),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppTitleValueWrapper.list(
            "Resolved On",
            displayValue(ticket.completionDateWithTime),
            isExpanded: false,
            isEnabled: false,
          ),
          AppTitleValueWrapper.list(
            "Created On",
            displayValue(ticket.createdDate),
            isEnabled: true,
            isExpanded: false,
          ),
          Row(
            children: [
              const AppSvgWrapper(
                Images.checkUpIcon,
                height: 16,
                width: 16,
              ),
              const Gap(4),
              Text(
                "${ticket.ageingDays ?? 'NA'} days",
                style: TextStyleWrapper.textStyle600(
                  fontSize: 12,
                  color: ColorWrapper.onLayerSuccess,
                ),
              )
            ],
          )
        ],
      )
    ]);
  }
}

// class TicketDetailsListItem extends StatelessWidget {
//   final TicketItem ticket;

//   const TicketDetailsListItem({super.key, required this.ticket});

//   @override
//   Widget build(BuildContext context) {
//     return AppCardWrapper(children: [
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//               const AppSvgWrapper(
//                 Images.flagFilledIcon,
//                 color: ColorWrapper.layerLevel3,
//                 width: 20,
//                 height: 20,
//               ),
//               const Gap(8),
//               AppTitleWrapper(ticket.rno),
//               const Gap(16),
//               ChipWrapper(
//                 text: ticket.status,
//                 status: ChipStatus.success,
//               ),
//               if (ticket.atmStatus.toLowerCase() == "down") ...[
//                 const Gap(8),
//                 const ChipWrapper(
//                   text: "Down",
//                   status: ChipStatus.danger,
//                 ),
//               ],
//               const Gap(16),
//               const AppSvgWrapper(
//                 Images.timerFilledIcon,
//                 color: ColorWrapper.onLayerWarning,
//                 width: 16,
//                 height: 16,
//               ),
//               const Gap(4),
//               Text(
//                 ticket.formattedDowntime,
//                 style: TextStyleWrapper.textStyle600(
//                   fontSize: 12,
//                   color: ColorWrapper.onLayerWarning,
//                 ),
//               ),
//             ],
//           ),
//           Row(
//             spacing: 16,
//             children: [
//               AppTitleValueWrapper.list(
//                 "Resolved On",
//                 ticket.completionDateWithTime,
//                 isExpanded: false,
//                 isEnabled: false,
//               ),
//               AppTitleValueWrapper.list(
//                 "Created On",
//                 ticket.createdDate,
//                 isEnabled: true,
//                 isExpanded: false,
//               ),
//               Row(
//                 children: [
//                   const AppSvgWrapper(
//                     Images.checkUpIcon,
//                     height: 16,
//                     width: 16,
//                   ),
//                   const Gap(4),
//                   Text(
//                     "${ticket.ageingDays} days",
//                     style: TextStyleWrapper.textStyle600(
//                       fontSize: 12,
//                       color: ColorWrapper.onLayerSuccess,
//                     ),
//                   )
//                 ],
//               )
//             ],
//           )
//         ],
//       ),
//       const Divider(color: ColorWrapper.borderDefault),
//       Row(
//         children: [
//           AppTitleValueWrapper.list("CE Name", ticket.ceUserId, isEnabled: true),
//           AppTitleValueWrapper.list("Latest ETA", ticket.etaDateTime ?? "-", isEnabled: true),
//           const Spacer(),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list("Owner", ticket.owner, isEnabled: true),
//           AppTitleValueWrapper.list("Vendor", ticket.vendor, isEnabled: true),
//           AppTitleValueWrapper.list("Sub Call Type", ticket.subCallType, isEnabled: true),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Remark",
//             ticket.customerRemark ?? "No remarks",
//             isEnabled: true,
//           ),
//         ],
//       ),
//     ]);
//   }
// }

// class TicketDetailsGridItem extends StatelessWidget {
//   final TicketItem ticket;

//   const TicketDetailsGridItem({super.key, required this.ticket});

//   @override
//   Widget build(BuildContext context) {
//     return AppCardWrapper(children: [
//       Row(
//         children: [
//           Row(
//             children: [
//               const AppSvgWrapper(
//                 Images.flagFilledIcon,
//                 color: ColorWrapper.layerLevel3,
//                 width: 20,
//                 height: 20,
//               ),
//               const Gap(8),
//               AppTitleWrapper(ticket.rno),
//             ],
//           ),
//           Row(
//             children: [
//               const Gap(16),
//               const AppSvgWrapper(
//                 Images.timerFilledIcon,
//                 color: ColorWrapper.onLayerWarning,
//                 width: 16,
//                 height: 16,
//               ),
//               const Gap(4),
//               Text(
//                 ticket.formattedDowntime,
//                 style: TextStyleWrapper.textStyle600(
//                   fontSize: 12,
//                   color: ColorWrapper.onLayerWarning,
//                 ),
//               ),
//               const Gap(16),
//               ChipWrapper(
//                 text: ticket.status,
//                 status: ChipStatus.success,
//               ),
//               if (ticket.atmStatus.toLowerCase() == "down") ...[
//                 const Gap(8),
//                 const ChipWrapper(
//                   text: "Down",
//                   status: ChipStatus.danger,
//                 ),
//               ],
//             ],
//           )
//         ],
//       ),
//       const Divider(color: ColorWrapper.borderDefault),
//       Row(
//         children: [
//           AppTitleValueWrapper.list("CE Name", ticket.ceUserId, isEnabled: true),
//           AppTitleValueWrapper.list("Latest ETA", ticket.etaDateTime ?? "-", isEnabled: true),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list("Owner", ticket.owner, isEnabled: true),
//           AppTitleValueWrapper.list("Vendor", ticket.vendor, isEnabled: true),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list("Sub Call Type", ticket.subCallType, isEnabled: true),
//         ],
//       ),
//       Row(
//         children: [
//           AppTitleValueWrapper.list(
//             "Remark",
//             ticket.customerRemark ?? "No remarks",
//             isEnabled: true,
//           ),
//         ],
//       ),
//       const Divider(color: ColorWrapper.borderDefault),
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           AppTitleValueWrapper.list(
//             "Resolved On",
//             ticket.completionDateWithTime,
//             isExpanded: false,
//             isEnabled: false,
//           ),
//           AppTitleValueWrapper.list(
//             "Created On",
//             ticket.createdDate,
//             isEnabled: true,
//             isExpanded: false,
//           ),
//           Row(
//             children: [
//               const AppSvgWrapper(
//                 Images.checkUpIcon,
//                 height: 16,
//                 width: 16,
//               ),
//               const Gap(4),
//               Text(
//                 "${ticket.ageingDays} days",
//                 style: TextStyleWrapper.textStyle600(
//                   fontSize: 12,
//                   color: ColorWrapper.onLayerSuccess,
//                 ),
//               )
//             ],
//           )
//         ],
//       )
//     ]);
//   }
// }

class LoadMoreButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool isLoading;

  const LoadMoreButton({
    super.key,
    required this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: isLoading ? null : onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          backgroundColor: ColorWrapper.blackColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                'Load More',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
      ),
    );
  }
}
