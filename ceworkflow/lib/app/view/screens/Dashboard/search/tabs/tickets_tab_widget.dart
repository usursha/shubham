import 'package:ceworkflow/app/models/dashboard_models/home_screen_response_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/ticket_details_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/start_travel/start_travel_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/update_ticket_down_call/update_ticket_down_call_screen.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Search_screen_Controllers/search_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class TicketsTabWidget extends ConsumerStatefulWidget {
  const TicketsTabWidget({super.key});

  @override
  _TicketsTabWidgetState createState() => _TicketsTabWidgetState();
}

class _TicketsTabWidgetState extends ConsumerState<TicketsTabWidget> {
  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   ref.watch(searchScreenController).getTicketScreen(ref);
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    // final ticketList = ref.watch(searchScreenController).ticketList;

    return ref.watch(searchScreenController).ticketList != null
        ? ref.watch(searchScreenController).textEditingController.text.length !=
                0
            ? Expanded(
              child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '${ref.watch(searchScreenController).ticketList!.length} found',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFF2D2D2D),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      // Divider(
                      //   color: CeColors.borderColor,
                      // ),
                      ref.watch(searchScreenController).ticketList != null && ref.watch(searchScreenController).ticketList.isNotEmpty
                          ? SizedBox(
                              // height: 60.h,
                              child: CardWidget(
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15),
                                      ),
                                      color: Colors.white),
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: ref
                                          .watch(searchScreenController)
                                          .ticketList!
                                          .length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        // late final controller = SlidableController(Scaffold.of(context));

                                  return GestureDetector(
                                    onTap: () async {
                                      DialogUtils.showLoader(NavigationService
                                          .navigatorKey.currentState!.context);
                                      int? tempDT = await ref!
                                          .read(updateTicketDownTimeController)
                                          .getUpdateTicketDownTime(
                                          ref.watch(searchScreenController).ticketList[index]
                                  .atmId!,
                                          ref.watch(searchScreenController).ticketList[index]
                                  .ticketNumber!);

                                      if (tempDT == 1) {
                                        Navigator.of(NavigationService
                                .navigatorKey.currentState!.context)
                                .pop();
                                        Navigator.push(
                                          NavigationService.navigatorKey.currentState!.context,
                                          MaterialPageRoute(
                                  builder: (context) =>
                                      TicketDetailsWidgetScreen(
                                          ref.watch(searchScreenController).ticketList[index]!
                                              .atmId!,
                                          ref.watch(searchScreenController).ticketList[index]!
                                              .ticketNumber!)),
                                        );
                                      } else {
                                        Navigator.of(NavigationService
                                            .navigatorKey.currentState!.context)
                                            .pop();
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                            backgroundColor: Colors.red,
                                            content:
                                            Text('Something went wrong ,Try again !!!!'),
                                          ),
                                        );
                                      }
                                    },
                                    child: Column(
                                      children: [
                                        AbsorbPointer(
                                          absorbing: index == 0 ? false : true,
                                          child: Slidable(
                                                // controller: controller,
                                                useTextDirection: false,
                                                endActionPane: ActionPane(
                                                  motion: ScrollMotion(),
                                                  extentRatio: 0.8,
                                                  children: [
                                                    SlidableAction(
                                                      onPressed: (context) async {
                                                        DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);

                                                        int? tempDT = await ref.read(updateTicketDownTimeController).getUpdateTicketDownTime(ref.watch(searchScreenController).ticketList[index].atmId!, ref.watch(searchScreenController).ticketList[index].ticketNumber!);

                                                        await ref.read(updateTicketDownTimeController).getUTRemarkBroadCategory(
                                                            subCallType: ref.watch(searchScreenController).ticketList[index].subcall!,
                                                        ticketNumber: ref.watch(searchScreenController).ticketList[index].ticketNumber!,
                                                        atmID: ref.watch(searchScreenController).ticketList[index].atmId!);

                                                        await ref.read(updateTicketDownTimeController).getUTRemarkSubCallType(broadCategory: ref.watch(searchScreenController).ticketList[index].owner!,subCallType: ref.watch(searchScreenController).ticketList[index].subcall ?? "");

                                                        await ref.read(updateTicketDownTimeController).getUTRemarkCustomer(broadCategory: ref.watch(searchScreenController).ticketList[index].owner!,subCallType: ref.watch(searchScreenController).ticketList[index].subcall!);

                                                        ref.read(updateTicketDownTimeController).selectedCategory == ref.watch(searchScreenController).ticketList[index].owner ?? "";
                                                        ref.read(updateTicketDownTimeController).selectedSubCallType = ref.watch(searchScreenController).ticketList[index].subcall;
                                                        ref.read(updateTicketDownTimeController).notifyListeners();


                                                        if(tempDT == 1)
                                                          {

                                                            ref.watch(updateTicketDownTimeController).updateEnable = ref.watch(searchScreenController).ticketList[index]!.updateEnable ?? true;
                                                            ref.watch(updateTicketDownTimeController).enableETA = true;
                                                            ref.watch(updateTicketDownTimeController).notifyListeners();
                                                            Navigator.of(NavigationService
                                                                .navigatorKey.currentState!.context)
                                                                .pop();
                                                            Navigator.push(
                                                              NavigationService
                                                                  .navigatorKey.currentState!.context,
                                                              MaterialPageRoute(
                                                                  builder: (context) =>
                                                                      UpdateTicketDownCallScreen()),
                                                            );
                                                          }
                                                        else
                                                          {
                                                            Navigator.of(NavigationService
                                                                .navigatorKey.currentState!.context)
                                                                .pop();
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                              SnackBar(
                                                                backgroundColor: Colors.red,
                                                                content:
                                                                Text('Something went wrong ,Try again !!!!'),
                                                              ),
                                                            );
                                                          }
                                                      },
                                                      backgroundColor: Color(0xFFCEEDF7),
                                                      foregroundColor: Color(0XFF00A7DB),
                                                      icon: Icons.update,
                                                      label: '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardUpdateTicket!.replaceAll(' ', '\n'), 'Update\nTicket')}',
                                                    ),
                                                    SlidableAction(
                                                      onPressed: (context) => {
                                                        checkTap(downCallListElement: ref.watch(searchScreenController).ticketList[index])
                                                      },
                                                      backgroundColor: Color(0XFFCFEFE6),
                                                      foregroundColor: Color(0XFF38B695),
                                                      icon: FontAwesomeIcons.dharmachakra,
                                                      label:
                                                      '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardStartTravel!.replaceAll(' ', '\n'), 'Start\nTravel')}',
                                                    ),
                                                  ],
                                                ),
                                                child: getCustomeCard(ref.watch(searchScreenController).ticketList[index])),
                                                      ),

                                                      Divider(),
                                                    ],
                                                  ),
                                                );
                                              }),
                                        ),
                        ),
                      ) :  Container(
                        margin: EdgeInsets.symmetric(
                            horizontal: 50, vertical: 94),
                        child: Center(
                          child: SvgPicture.asset(
                              'assets/images/ticket_not_found.svg'),
                        ),
                      ),
                    ],
                  ),
              ),
            )
            : Container()
        : Container();
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  checkTap({required DownCallListElement downCallListElement}) async {
    try {
      int? tempDT = await ref
          .read(homeScreenController)
          .getGlobalTravelStatus(ref);

      if (tempDT == -1) {
        DialogUtils.showCustomError(
            NavigationService.navigatorKey.currentContext!,
            'Something went wrong',
            '');

        return;
      }

      if ((downCallListElement.isTravelling! == 1 && tempDT == 1) ||
          (downCallListElement.isTravelling! == 0 && tempDT == 0)) {
        Navigator.push(
          NavigationService.navigatorKey.currentState!.context,
          MaterialPageRoute(
              builder: (context) => StartTravelScreen(
                downCallListElement: downCallListElement,
                atmId: downCallListElement.atmId!,
                ticketNumber: downCallListElement.ticketNumber!,
              )),
        );
      } else {
        DialogUtils.showCustomError(
            NavigationService.navigatorKey.currentContext!,
            'Work in progress for other ticket',
            '');
      }
    } catch (e) {
      DialogUtils.showCustomError(
          NavigationService.navigatorKey.currentContext!,
          'There was an error ',
          '');
    }
  }

  Widget getCustomeCard(DownCallListElement ticket) {
    return GestureDetector(
      onTap: () async {
        DialogUtils.showLoader(
            NavigationService.navigatorKey.currentState!.context);
        int? tempDT = await ref
            .read(updateTicketDownTimeController)
            .getUpdateTicketDownTime(ticket.atmId!, ticket!.ticketNumber!);
        await ref
            .read(updateTicketDownTimeController)
            .getUTRemarkSubCallType(broadCategory: ticket!.owner!,subCallType: ticket!.subcall ?? "");

        if (tempDT == 1) {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
          Navigator.push(
            NavigationService.navigatorKey.currentState!.context,
            MaterialPageRoute(
                builder: (context) =>
                    TicketDetailsWidgetScreen(
                        ticket.atmId!,
                        ticket.ticketNumber!)),
          );
        } else {
          Navigator.of(NavigationService.navigatorKey.currentState!.context)
              .pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text('Something went wrong ,Try again !!!!'),
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 1),
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    ticket.ticketNumber ?? '',
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 15,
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
                  child: Text(
                    ticket.atmId ?? '',
                    textAlign: TextAlign.end,
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF737373),
                      ),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
