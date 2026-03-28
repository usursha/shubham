import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';

class TicketHistoryGridWidget extends StatelessWidget {
  final TicketItem ticketItem;
  const TicketHistoryGridWidget({super.key, required this.ticketItem});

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
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 88,
            width: 404,
            color: Colors.white,
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xff737373),
                          ),
                          children: <TextSpan>[
                            const TextSpan(text: 'Ticket No. '),
                            TextSpan(
                              text: ticketItem.ticketNumber ?? 'N/A',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xff2D2D2D),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xff737373),
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: ticketItem.etaDateTime ?? '',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Expanded(
                    child: SizedBox(
                  height: 20,
                )),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Owner',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          ticketItem.owner ?? 'N/A',
                          style: const TextStyle(
                            fontSize: 16.0,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sub Call Type',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          ticketItem.subcall ?? 'N/A',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16.0,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      // width: 48,
                      height: 48,
                      // decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(2),
                      //     color: const Color(0xffFFEBEE)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // const Icon(
                          //   Icons.update,
                          //   color: Colors.red,
                          //   size: 16,
                          // ),

                          const Text(
                            'Time',
                            style: TextStyle(
                              fontSize: 12.0,
                            ),
                          ),

                          Text(
                            ticketItem.downTime ?? 'N/A',
                            style: const TextStyle(
                              fontSize: 12.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: RichText(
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
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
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
          ),
        ],
      ),
    );
  }
}
