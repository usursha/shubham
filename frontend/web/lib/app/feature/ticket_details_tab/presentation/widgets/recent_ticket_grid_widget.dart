import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';

class RecentTicketGridWidget extends StatelessWidget {
  final FlagedTicketData ticketItem;
  const RecentTicketGridWidget({super.key, required this.ticketItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      width: 370,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: Container(
        margin: const EdgeInsets.only(top: 5),
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 230,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xff737373),
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Ticket No. ',
                              style: TextStyleWrapper.textStyle400(
                                fontSize: 15,
                                color: const Color(0xff737373),
                              ),
                            ),
                            TextSpan(
                              text: ticketItem.ticketNumber ?? 'N/A',
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 15,
                                color: const Color(0xff2D2D2D),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CE Name',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyleWrapper.textStyle400(
                              fontSize: 15,
                              color: const Color(0xff737373),
                            ),
                          ),
                          Text(
                            ticketItem.ceName ?? 'N/A',
                            style: TextStyleWrapper.textStyle600(
                              fontSize: 15,
                              color: const Color(0xff2D2D2D),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Owner',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyleWrapper.textStyle400(
                                    fontSize: 15,
                                    color: const Color(0xff737373),
                                  ),
                                ),
                                Text(
                                  ticketItem.owner ?? 'N/A',
                                  maxLines: 1,
                                  style: TextStyleWrapper.textStyle600(
                                    fontSize: 15,
                                    color: const Color(0xff2D2D2D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Expanded(
                            flex: 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'Sub Call Type',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyleWrapper.textStyle400(
                                    fontSize: 15,
                                    color: const Color(0xff737373),
                                  ),
                                ),
                                Text(
                                  ticketItem.subcall ?? 'N/A',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyleWrapper.textStyle600(
                                    fontSize: 15,
                                    color: const Color(0xff2D2D2D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Latest Resolution ETA ',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyleWrapper.textStyle400(
                              fontSize: 15,
                              color: const Color(0xff737373),
                            ),
                          ),
                          Text(
                            ticketItem.etaDateTime ?? 'N/A',
                            style: TextStyleWrapper.textStyle600(
                              fontSize: 15,
                              color: const Color(0xff2D2D2D),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 80,
                  child: Column(
                    children: [
                      SvgPicture.asset("assets/images/flag_red.svg"),
                      const SizedBox(
                        height: 16,
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                            color: Color(0xFFFFEBEE),
                            borderRadius: BorderRadius.all(Radius.circular(4))),
                        child: Column(
                          children: [
                            SvgPicture.asset("assets/images/eta_clock.svg"),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              ticketItem.downTime,
                              maxLines: 2,
                              style: TextStyleWrapper.textStyle400(
                                  fontSize: 12, color: const Color(0xFFB1000E)),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(8),
                    bottomRight: Radius.circular(8)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xff737373),
                      ),
                      children: <TextSpan>[
                        const TextSpan(
                          text: 'Issue ',
                        ),
                        TextSpan(
                          text: ticketItem.error ?? 'N/A',
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xff2D2D2D),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xff737373),
                          ),
                          children: <TextSpan>[
                            const TextSpan(
                              text: 'Resolution ',
                            ),
                            TextSpan(
                              text: ticketItem.travelEta != null
                                  ? '${ticketItem.travelEta}'
                                  : 'N/A',
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          //TODO():""
                        },
                        child: Container(
                          height: 24,
                          width: 24,
                          //padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: const Color(0xffF9F9F9),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.keyboard_arrow_right_sharp,
                              color: Colors.red,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
