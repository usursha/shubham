import 'package:ceworkflow/app/models/dashboard_models/assigned_atm_response.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/assigned_atm/widget/atm_details_screen.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Assigned_Atm_Controllers/assigned_atm_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Search_screen_Controllers/search_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AtmidTabWidget extends ConsumerStatefulWidget {
  const AtmidTabWidget({super.key});

  @override
  ConsumerState<AtmidTabWidget> createState() => _AtmidTabWidgetState();
}

class _AtmidTabWidgetState extends ConsumerState<AtmidTabWidget> {
  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(searchScreenController).getAllAtm();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final allAtmResponseFinal =
        ref.watch(searchScreenController).allAtmResponse;
    return allAtmResponseFinal != null
        ? ref.watch(searchScreenController).textEditingController.text.length !=
                0
            ? Expanded(
              child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '${allAtmResponseFinal.length} found',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFF2D2D2D),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Divider(
                        color: CeColors.borderColor,
                      ),
                      allAtmResponseFinal != null && allAtmResponseFinal.isNotEmpty
                          ? CardWidget(
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(15),
                                  ),
                                  color: Colors.white),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: allAtmResponseFinal.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return getCustomeCard(
                                          allAtmResponseFinal[index]);
                                    }),
                              ),
                            ),
                          )
                          : Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 50, vertical: 94),
                              child: Center(
                                child: SvgPicture.asset(
                                    'assets/images/search_atm_not_found.svg'),
                              ),
                            ),
                    ],
                  ),
              ),
            )
            : Container()
        : Container();
  }

  Widget getCustomeCard(AssignedAtmResponse atm) {
    return GestureDetector(
      onTap: () async {
        DialogUtils.showLoader(
            NavigationService.navigatorKey.currentState!.context);
        int? tempDT = await ref
            .read(assignedAtmController)
            .getAssignedAtmDetails(atm.atmId!);

        await ref
            .read(assignedAtmController)
            .getAssignedAtmTicketHistory(atm.atmId!);

        if (tempDT == 1) {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
          Navigator.push(
            NavigationService.navigatorKey.currentState!.context,
            MaterialPageRoute(builder: (context) => AtmDetailsScreen()),
          );
        } else {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
        }
      },
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  atm.atmId ?? '',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        atm.location ?? '',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFF737373),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Divider(),
        ],
      ),
    );
  }
}
