import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';

int selectedIndex = 0; //dont set it to 0
ValueNotifier<int> selectedDialogIndex = ValueNotifier(-1);
ValueNotifier<int> selectedDialogSubIndex = ValueNotifier(-1);
ValueNotifier<bool> isSubDialogVisible = ValueNotifier(false);

class SidebarStackContainer extends ConsumerStatefulWidget {
  final Widget child;
  const SidebarStackContainer({super.key, required this.child});

  @override
  _SidebarStackContainerState createState() => _SidebarStackContainerState();
}

class _SidebarStackContainerState extends ConsumerState<SidebarStackContainer> {
  // List<Widget> customeWidget = [
  //   Home(), //0
  //   IndexOfAtmScreen(), //1
  //   const InitiateCeMappingScreen(), //2
  //   const InitiateTemporarilyCeMappingScreen(), //3
  //   const IndexOfTemporarilyMappedCeScreen(), // 4
  //   const CeMappingScreen(), //5
  //   TicketScreen(), //6
  //   const ReportsScreen(), //7
  //   const BulkUpload(), //8
  //   const Center(child: Text("Under Development 9")), //9
  //   const Center(child: Text("Under Development 10")), // 10
  //   ViewRaisedTicketsScreen(), //11
  //   const AtmDetailsScreen(), //12
  //   const SizedBox(), //13
  //   const SizedBox(), //14
  //   CeDetailsScreen(), //15
  //   const LeaderBoard(), //17
  //   TeamLeaderboard(), //16
  //   MyScorecard(), //18
  //   const SizedBox(), //19
  //   const SizedBox(), //20
  //   const SizedBox(), //21
  //   const SizedBox(), //22
  //   const SizedBox(), //23
  //   const SizedBox(), //24
  // ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: ref.watch(sideBarController).isExpanded ? 230 : 72,
            ),
            Expanded(
              child: Container(
                  color: const Color(0xffF2F2F2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(
                        width: 30,
                      ),
                      Expanded(
                        child: ref.watch(sideBarController).openIndex == -1
                            ? const Center(
                                child: SmallCircularLoader(),
                              )
                            : widget.child,
                      ),
                      // const SizedBox(
                      //   width: 30,
                      // ),
                    ],
                  )),
            ),
          ],
        ),
        // context.read<CMSideBarWidget>()
        // setUpLocator<CMSideBarWidget>()
        const CMSideBarWidget()
        // SizedBox(
        //     width: MediaQuery.of(context).size.width -
        //         (ref.watch(sideBarController).isExpanded
        //             ? 260
        //             : ref.watch(sideBarController).showMenu
        //                 ? 200
        //                 : 110),
        //     child: const CMSideBarWidget()),
      ],
    );
  }
}
