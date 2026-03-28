import 'package:ceworkflow/app/models/dashboard_models/prompte_model.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomeCardPrompteWidget extends ConsumerStatefulWidget {
  UpdateTicketPrompteResponse? datum;
  int? index;
  CustomeCardPrompteWidget({super.key, this.datum, this.index});

  @override
  _CustomeCardPrompteWidgetState createState() =>
      _CustomeCardPrompteWidgetState();
}

class _CustomeCardPrompteWidgetState
    extends ConsumerState<CustomeCardPrompteWidget> {
  // bool isExpand = false;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black,
      color: Colors.white,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            color: Colors.white),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Text(
                    '${widget.datum?.srNo.toString() ?? ""}',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  )),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          ref
                              .watch(updateTicketDownTimeController)
                              .changeIsExpandPrompte(widget.index);
                        });
                      },
                      icon: Icon(
                        ref
                                .watch(updateTicketDownTimeController)
                                .isExpandPrompte[widget.index!]
                            ? Icons.keyboard_arrow_down
                            : Icons.keyboard_arrow_right,
                        color: Color(0XFFFF0026),
                      ))
                ],
              ),
              ref
                      .watch(updateTicketDownTimeController)
                      .isExpandPrompte[widget.index!]
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        getCustomeCard(widget.datum!),
                        // ListView.builder(
                        //     shrinkWrap: true,
                        //     physics: NeverScrollableScrollPhysics(),
                        //     itemCount: widget.contacts!.length ?? 0,
                        //     itemBuilder: (BuildContext context, int index) {
                        //       return Column(
                        //         children: [
                        //           getCustomeCard(
                        //               widget.datum!.contacts![index]),
                        //           SizedBox(
                        //             height: 20,
                        //           ),
                        //         ],
                        //       );
                        //     }),
                      ],
                    )
                  : Container()
            ],
          ),
        ),
      ),
    );
  }

  Widget getCustomeCard(UpdateTicketPrompteResponse contact) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          '${contact.promptMsg}',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
        SizedBox(
          height: 8,
        ),
      ],
    );
  }
}
