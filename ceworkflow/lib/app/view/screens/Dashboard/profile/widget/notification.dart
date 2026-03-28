import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/notification_widget/all_notification.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/profile/notification_widget/ticket_tab.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  bool? showBack;
  int tabIndex = 0;

  NotificationScreen({super.key, this.showBack = false, this.tabIndex = 0});

  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen>
    with TickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    _controller = TabController(length: 3, vsync: this, initialIndex: widget.tabIndex);

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Widget> getTab = [
    AllNotificationWidget(),
    NoDataFoundWidget(),
    TicketTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      context: context,
      builder: (context, orientation, screenType) {
        return Scaffold(
          appBar: AppBar(
            centerTitle: true,
            automaticallyImplyLeading: widget.showBack!,
            leading: GestureDetector(
              onTap: ()
              {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Notification Screen",
                    action: "Taped on back button"
                ));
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
              // child: Icon(Icons.arrow_back_ios,size: 17,),
            ),
            title: Text(
                'Notification',
                style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
            ),
          ),
          backgroundColor: CeColors.backgroundColor,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
            child: CardWidget(
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(15),
                    ),
                    color: Colors.white),
                child: Column(
                  children: [
                    SizedBox(
                      height: 7,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: AppVersionWidget(),
                    ),
                    SizedBox(
                      height: 7,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: TabBar(
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicatorColor: Color(0XFFB1000E),
                          labelColor: Color(0XFFB1000E),
                          unselectedLabelColor: Color(0XFF4D4D4D),
                          onTap: (value) {
                            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                screen: "Notification Screen",
                                action: ref.watch(telemetryServiceController).notificationScreenTabs(value: value)
                            ));
                            setState(() {});
                          },
                          controller: _controller,
                          padding: EdgeInsets.zero,
                          tabs: [
                            Tab(
                              child: Text("All (0)"),
                            ),
                            Tab(
                              child: Text("Announcements (0)"),
                            ),
                            Tab(
                              child: Text("Tickets (${ref.read(profileController).manualTicketResponseModel == null ? 0 : ref.read(profileController).manualTicketResponseModel!.data.totalRecords})"),
                            ),
                          ]),
                    ),
                    Expanded(
                      child:
                          SingleChildScrollView(child: getTab[_controller.index]),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget allNotification() {
    return SingleChildScrollView(
      child: ListView.builder(
          shrinkWrap: true,
          itemCount: 5,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
                leading: const Icon(Icons.list),
                trailing: const Text(
                  "GFG",
                  style: TextStyle(color: Colors.green, fontSize: 15),
                ),
                title: Text("List item $index"));
          }),
    );
  }
}
