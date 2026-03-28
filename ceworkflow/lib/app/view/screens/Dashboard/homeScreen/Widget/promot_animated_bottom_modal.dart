import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/custome_card_prompte_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/custome_card_hyp_matrix_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

class AnimatedBottomModal extends ConsumerWidget {
  @override
  Widget build(BuildContext context, ref) {
    var updateTicketPrompteList =
        ref.read(updateTicketDownTimeController).updateTicketPrompteList;
    return ref
                .watch(updateTicketDownTimeController)
                .updateTicketPrompteList
                .length !=
            0
        ? SingleChildScrollView(
            child: CardWidget(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 15,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Prompts",
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw600,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: updateTicketPrompteList.length ?? 0,
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            children: [
                              CardWidget(
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                      border: Border.all(color: CeColors.borderColor),
                                      color: Colors.white),
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${updateTicketPrompteList[index].promptMsg}',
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
                                    ),
                                  ),
                                ),
                              ),
                              // CustomeCardPrompteWidget(
                              //     datum: updateTicketPrompteList[index],
                              //     index: index),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          );
                        }),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          )
        : Center(
            child: SizedBox(
            width: 50,
            height: 50,
            child: LoadingIndicator(
              indicatorType: Indicator.ballGridPulse,
              colors: const [Colors.red],
              strokeWidth: 2,
              backgroundColor: Colors.transparent,
            ),
          ));
  }
}
