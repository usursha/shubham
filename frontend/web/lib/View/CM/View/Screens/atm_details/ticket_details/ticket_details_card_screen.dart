import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/colors.dart';

import '../../../../../../Utils/Constants/size.dart';

class TicketDetailsCardScreen extends ConsumerStatefulWidget {
  const TicketDetailsCardScreen(
      {required this.counts, required this.countMap, super.key});
  final dynamic counts, countMap;

  @override
  ConsumerState<TicketDetailsCardScreen> createState() =>
      _TicketDetailsScreenState();
}

class _TicketDetailsScreenState extends ConsumerState<TicketDetailsCardScreen> {
  var isTopMenuSelectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      children: [
        Row(
          children: [
            Expanded(
                child: ListTile(
              title: Text(
                "Recent Tickets",
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: AppSize.fw600,
                    color: Color(0XFF2D2D2D),
                  ),
                ),
              ),
            )),
            const Spacer(),
            viewTypeListToGrid(),
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: 8,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isTopMenuSelectedIndex = index;
                  });
                },
                child: Container(
                  width: 130,
                  height: 64,
                  decoration: isTopMenuSelectedIndex == index
                      ? BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.red[600]!,
                              Colors.red,
                            ], // Using red and dark red
                          ),
                          borderRadius: BorderRadius.circular(12),
                        )
                      : BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white,
                              Colors.white70
                            ], // Using red and dark red
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                  child: ListTile(
                    title: Text(
                      ///ticketData?.ticketCategoryCount.total
                      'widget.countMap.values.elementAt(index).toString()',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: AppSize.fw600,
                          color: isTopMenuSelectedIndex == index
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                    subtitle: Text(
                      'widget.countMap.keys.elementAt(index)',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: AppSize.fw600,
                          color: isTopMenuSelectedIndex == index
                              ? Colors.white
                              : const Color(0XFF2D2D2D),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget viewTypeListToGrid() => DottedBorder(
        borderType: BorderType.RRect,
        radius: const Radius.circular(4),
        padding: const EdgeInsets.all(4),
        color: Colors.white,
        child: Row(
          children: [
            Container(
              width: 38,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: AppColor.whiteColor,
              ),
              child: const Icon(
                Icons.list_outlined,
                color: Colors.red,
                size: 24,
              ),
            ),
            Container(
              width: 38,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: AppColor.whiteColor,
              ),
              child: const Icon(
                Icons.grid_on,
                color: Colors.red,
                size: 24,
              ),
            ),
          ],
        ),
      );

  Widget recentTicketTopMenus() => SizedBox(
        height: 80,
        width: MediaQuery.of(context).size.width,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: false,
          itemCount: widget.counts.length,
          itemBuilder: (BuildContext ctx, int index) => Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  isTopMenuSelectedIndex = index;
                });
              },
              child: Container(
                width: 130,
                height: 64,
                decoration: isTopMenuSelectedIndex == index
                    ? BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.red[600]!,
                            Colors.red,
                          ], // Using red and dark red
                        ),
                        borderRadius: BorderRadius.circular(12),
                      )
                    : BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            Colors.white70
                          ], // Using red and dark red
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                child: ListTile(
                  title: Text(
                    ///ticketData?.ticketCategoryCount.total
                    'widget.countMap.values.elementAt(index).toString()',
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: AppSize.fw600,
                        color: isTopMenuSelectedIndex == index
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                  subtitle: Text(
                    'widget.countMap.keys.elementAt(index)',
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: AppSize.fw600,
                        color: isTopMenuSelectedIndex == index
                            ? Colors.white
                            : const Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}
