import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/widget/custome_card_hyp_matrix_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

class UpdateTicketHypMatrixScreen extends ConsumerStatefulWidget {
  const UpdateTicketHypMatrixScreen({super.key});

  @override
  _UpdateTicketHypMatrixScreenState createState() =>
      _UpdateTicketHypMatrixScreenState();
}

class _UpdateTicketHypMatrixScreenState
    extends ConsumerState<UpdateTicketHypMatrixScreen> {
  @override
  Widget build(BuildContext context) {
    var updateTicketHpyMatrixList =
        ref.read(updateTicketDownTimeController).updateTicketHpyMatrixList;
    return Scaffold(
        backgroundColor: Color(0XFFF2F2F2),
        appBar: AppBar(
          centerTitle: true,
          leading: GestureDetector(
            onTap: ()
            {
              Navigator.pop(context);
            },
            child: SizedBox(
                height: 24,
                width: 24,
                child: Center(
                  child: SvgPicture.asset("assets/images/back_icon.svg",
                    height: 24,
                    width: 24,),
                )),
          ),
          title: Text(
              'HPY Matrix',
              style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
          ),
        ),
        body: ref.watch(updateTicketDownTimeController).updateTicketHpyMatrixList != null
            ? SingleChildScrollView(
                child: Container(
                  color: CeColors.backgroundColor,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 17, right: 17),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            SvgPicture.asset("assets/images/location_icon.svg"),
                            SizedBox(
                              width: 5,
                            ),
                            Flexible(
                              child: Text(
                                '${updateTicketHpyMatrixList?.location ?? ""} ',
                                  style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: updateTicketHpyMatrixList!.data!.length ?? 0,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  CustomeCardHypMatrixWidget(
                                      datum: updateTicketHpyMatrixList.data![index],
                                      index: index),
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
            : Center(child: SmallCircularLoader()));
  }
}
