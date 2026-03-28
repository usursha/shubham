// ignore_for_file: library_private_types_in_public_api

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/sub_menu_dialog_widget.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/model/logout_model.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_bloc.dart';
import 'package:ops360/app/feature/login/presentation/bloc/login_event.dart';
import 'package:ops360/app/feature/login/presentation/pages/login.dart';

import '../../../../Data/Local/shared_preference.dart';
import '../../../../Data/Remote/Network/retrofit/api_calls.dart';
import '../../../../Utils/Constants/constants.dart';
import '../../../../Utils/navigation_service.dart';
import '../../riverpod_controllers.dart';

class CMSideBarWidget extends ConsumerStatefulWidget {
  const CMSideBarWidget({super.key});

  @override
  _CMSideBarWidgetState createState() => _CMSideBarWidgetState();
}

class _CMSideBarWidgetState extends ConsumerState<CMSideBarWidget> {
  static int prevIndex = -1;
  bool _isShowLoader = false;
  LogoutModel? logoutModel;

  getLogoutCall(String refreshToken) async {
    try {
      // _isShowLoader = true;
      var response = await LogoutCall.logOutCall(refreshToken);

      if (response == null) {
        Fluttertoast.showToast(msg: response!.length.toString());
      } else if (response != null) {
        print("logout response${response}");
        // final Map<String, dynamic> logOut = json.decode(source);
        // //Map<String, dynamic> logOut = jsonDecode(response);
        LogoutModel logoutModel = logoutModelFromJson(response);
        print("logoutModel?.responseCode.toString() ${logoutModel?.responseCode.toString()}");
        if (logoutModel.responseCode == 204) {
          ref.watch(sideBarController).openIndex = 0;
          ref.watch(sideBarController).isExpanded = false;
          ref.watch(sideBarController).expOpen = 0;
          cdms.length = 0;
          selectedIndex = 0;
          ref.read(flagStatusController).CmSynopsisList.clear();
          ref.read(flagStatusController).isLoader = true;

          serviceLocator<LoginBloc>().add(LogoutClickEvent());

          serviceLocator<AppRouter>().replaceAll([LoginRoute()]);
          // navState!.pushNamedAndRemoveUntil(Login.route, (route) => false);
        } else {
          Fluttertoast.showToast(msg: logoutModel.message ?? "");
        }

        setState(() {});
      }
    } catch (e) {
      print("Error during logout: $e");
      Fluttertoast.showToast(msg: "Logout failed. Please try again.");
    }
  }

  // //Counts of Tickets
  // int breakDown = 0;
  // int service = 0;
  // int updated = 0;

// ref.watch(sideBarController).showMenu 360 : 200,
  String ceName = "";
  String ceEmail = "";
  @override
  void initState() {
    initData();
    var openIndex = ref.read(sideBarController).openIndex;
    if (openIndex > 15) {}
    super.initState();
  }

  double get widthOfSidebar => ref.watch(sideBarController).isExpanded
      ? 260
      : ref.watch(sideBarController).showMenu
          ? 200
          : 110;

  double get paddingOfDialog => ref.watch(sideBarController).isExpanded ? 200 : 65;

  @override
  Widget build(BuildContext context) {
    // final dashBoardRaisedTicketCount = ref.watch(dashboardRaisedTicketCountController).dashboardRaisedTicketCounts;
    // String dashBoardRaisedTicketCountMain = dashBoardRaisedTicketCount;
    //
    // if(dashBoardRaisedTicketCountMain.isNotEmpty){
    //   final dashBoardRaisedTicketCount  = jsonDecode(dashBoardRaisedTicketCountMain);
    //   breakDown = dashBoardRaisedTicketCount['breakdown'] ?? 0;
    //   service = dashBoardRaisedTicketCount['service'] ?? 0;
    //   updated = dashBoardRaisedTicketCount['updated'] ?? 0;
    //   // total = dashBoardRaisedTicketCount['total'] ?? 0;
    // }

    return profileDialog(child: row());
  }

  Widget profileDialog({required Widget child}) {
    print("profileDialog openIndex ${selectedDialogIndex}- $selectedDialogSubIndex");
    return Stack(
      fit: StackFit.loose,
      children: [
        child,
        Padding(
          padding: EdgeInsets.only(left: paddingOfDialog),
          // padding: EdgeInsets.only(left: widthOfSidebar),
          child: ValueListenableBuilder(
              valueListenable: isSubDialogVisible,
              builder: (context, isVisible, child) {
                if (isVisible) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SubMenuDialogWidget2(
                        selectedMenu: selectedDialogIndex.value,
                        selectedSubMenu: selectedDialogSubIndex.value,
                        selected: selectedDialogIndex,
                        selectedSub: selectedDialogSubIndex,
                        onChanged: (val) async {
                          if (val == 21) {
                            String refreshToken = await SharedPrefUtils.getString(UserDetails.refreshToken) ?? "";
                            print("RefreshToke______$refreshToken");
                            setState(() {
                              getLogoutCall(refreshToken);
                              // SharedPrefUtils.clearData();
                            });

                            print('logout');
                          }
                          print("onChanged $val - prev selected = ${selectedDialogIndex.value}");
                          selectedDialogIndex.value = val;
                          selectedDialogSubIndex.value = -1;
                          setState(() {
                            selectedIndex = val;
                          });
                          print(
                              "after onChanged ${selectedDialogSubIndex.value} - prev selected = ${selectedDialogIndex.value}");
                        },
                        onChangedSub: (val) {
                          var shouldNavigateToRoot = selectedDialogSubIndex.value == -1;

                          print("onChangedSub $val - selected = ${selectedDialogSubIndex.value}");
                          selectedDialogSubIndex.value = val;

                          // var openIndex = ref.read(sideBarController).openIndex;
                          // print("Selected Sidebar before $openIndex" );
                          isSubDialogVisible.value = false;
                          ref.read(sideBarController).openIndex = val;
                          ref.read(sideBarController).expOpen = val;
                          ref.watch(sideBarController).notifyListeners();
                          setState(() {
                            selectedIndex = val;
                          });

                          if (shouldNavigateToRoot) {
                            Navigator.popUntil(context, (route) => route.isFirst);
                          }
                          // Navigator.of(context).pop();

                          // openIndex = ref.read(sideBarController).openIndex;
                          //
                          // print("Selected Sidebar after $openIndex");
                        },
                        // context: context,
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }),
        ),
      ],
    );
  }

  Widget row() {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      ref.watch(sideBarController).isExpanded ? blackIconTiles() : blackIconMenu(),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: 27,
          ),
          GestureDetector(
            onTap: expandOrShrinkDrawer,
            child: Container(
              decoration: const BoxDecoration(
                  color: Color(0XFFFF0026),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  )),
              child: const Padding(
                padding: EdgeInsets.only(top: 4, bottom: 4, left: 3, right: 5),
                child: Icon(
                  Icons.code,
                  size: 22,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Expanded(child: invisibleSubMenus()),
        ],
      ),
    ]);
  }

  Widget blackIconTiles() {
    return Container(
      width: 230,
      color: AppColor.complexDrawerBlueGrey,
      child: Column(
        children: [
          controlTile(),
          const Padding(
            padding: EdgeInsets.only(left: 8.0, right: 8),
            child: Row(
              children: [
                /*Expanded(
                  child: Container(
                    height: 35,
                    child: TextFormField(
                      // controller: _textEditingController,
                      onChanged: (value) {
                        // if (_formKey.currentState!.validate()) {
                        //   // Form is validated, handle submission here
                        //   String inputText =
                        //       _textEditingController.text;
                        //   print('Input text: $inputText');
                        // }

                        print('Input text: $value');
                      },
                      style: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: AppSize.fw400,
                          color: Colors.white,
                        ),
                      ),
                      decoration: InputDecoration(
                        hintText: "Search",
                        contentPadding: const EdgeInsets.only(bottom: 5),
                        hintStyle: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 12,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFFB3B3B3),
                          ),
                        ),
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(
                          CupertinoIcons.search,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                      // validator: _validateInput,
                    ),
                  ),
                ),*/
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: cdms.length,
              itemBuilder: (BuildContext context, int index) {
                //  if(index==0) return controlTile();

                CDM cdm = cdms[index];
                bool selected = selectedIndex == index;
                return InkWell(
                  onTap: () async {
                    ref.watch(sideBarController).openIndex = -1;
                    isSubDialogVisible.value = false;
                    selectedDialogIndex.value = -1;
                    selectedDialogSubIndex.value = -1;
                    ref.watch(sideBarController).notifyListeners();
                    await Future.delayed(const Duration(milliseconds: 200));

                    print("object1 - $index");
                    setState(() {
                      selectedIndex = index;
                    });

                    // if(selectedIndex == 0)
                    // {
                    // Navigator.of(context)
                    //     .pushNamedAndRemoveUnt//il('/cm_dashboard', (Route<dynamic> route) => false);
                    // Navigator.popUntil(context, (route) => route.isFirst);
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => CMDashboardScreen()));
                    //}

                    if (cdm.submenus.isEmpty) {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    }

                    ref.watch(sideBarController).openIndex = cdms[index].idx;

                    ref.watch(sideBarController).expOpen = cdms[index].idx;

                    ref.watch(sideBarController).notifyListeners();

                    print("--->>${cdms[index].idx}");
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(4),
                        ),
                        color: (selectedIndex == index && cdm.submenus.isEmpty)
                            ? AppColor.drawerSelectedTile
                            : Colors.transparent,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0, right: 8),
                        child: cdm.submenus.isEmpty
                            ? Padding(
                                padding: const EdgeInsets.only(top: 8, bottom: 8),
                                child: Row(
                                  children: [
                                    cdm.icon,
                                    const SizedBox(
                                      width: 13.6,
                                    ),
                                    Text(
                                      cdm.title,
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppSize.fw600,
                                          color: AppColor.whiteColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : ExpansionTile(
                                tilePadding: EdgeInsets.zero,
                                childrenPadding: EdgeInsets.zero,
                                enabled: cdm.submenus.isNotEmpty,
                                initiallyExpanded: selectedIndex == index,
                                onExpansionChanged: (z) {
                                  print("object2");
                                  setState(() {
                                    selectedIndex = z ? index : -1;
                                  });

                                  isSubDialogVisible.value = false;
                                  selectedDialogIndex.value = -1;
                                  selectedDialogSubIndex.value = -1;
                                  ref.watch(sideBarController).expOpen = cdms[index].idx;
                                },
                                // leading: cdm.icon,
                                title: Row(
                                  children: [
                                    cdm.icon,
                                    const SizedBox(
                                      width: 13.6,
                                    ),
                                    Text(
                                      "${cdm.title}",
                                      style: GoogleFonts.lato(
                                        textStyle: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: AppSize.fw600,
                                          color: AppColor.whiteColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: cdm.submenus.isEmpty
                                    ? const Text('')
                                    : Icon(
                                        selected ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                        color: Colors.white,
                                      ),
                                children: [
                                    ListView.builder(
                                        shrinkWrap: true,
                                        padding: const EdgeInsets.all(6),
                                        itemCount: cdm.submenus.length,
                                        itemBuilder: (context, index) {
                                          CDM subMenu = cdm.submenus[index];
                                          return sMenuButton(subMenu, false, index);
                                        }),
                                  ]),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 12, right: 12),
            child: Divider(
              color: Color(0XFF4D4D4D),
            ),
          ),
          accountTile(),
        ],
      ),
    );
  }

  Widget controlTile() {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 30),
      child: ListTile(
        leading: Container(
          height: 40.px,
          width: 40.px,
          decoration: const BoxDecoration(
              color: Color(0XFF4D4D4D),
              borderRadius: BorderRadius.all(
                Radius.circular(8),
              )),
          // child: Padding(
          //   padding:
          //       const EdgeInsets.only(left: 5, right: 5, top: 3, bottom: 3),
          //   child: Text(
          //     'UP',
          //     style: GoogleFonts.lato(
          //       textStyle: const TextStyle(
          //         fontSize: 26,
          //         fontWeight: AppSize.fw800,
          //         fontStyle: FontStyle.italic,
          //         color: Color(0XFFFF0026),
          //       ),
          //     ),
          //   ),
          // ),
          child: Image.asset('assets/logo/logo_login.png'),
        ),
        // title: Text(
        //   "Unified Portal",
        //   style: GoogleFonts.lato(
        //     textStyle: const TextStyle(
        //       fontSize: 17,
        //       fontWeight: AppSize.fw600,
        //       color: AppColor.whiteColor,
        //     ),
        //   ),
        // ),
      ),
    );
  }

  Widget blackIconMenu() {
    return Container(
      // duration: const Duration(seconds: 1),
      width: 72,
      color: AppColor.complexDrawerBlack,
      child: Column(
        children: [
          controlButton(),
          /*InkWell(
              onTap: () {
                expandOrShrinkDrawer();
              },
              child: const Icon(
                CupertinoIcons.search,
                color: Colors.white,
              )),*/
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: cdms.length,
                itemBuilder: (contex, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: InkWell(
                      onTap: () async {
                        setState(() {
                          prevIndex = selectedIndex;
                          selectedIndex = index;
                        });

                        isSubDialogVisible.value = false;
                        selectedDialogIndex.value = -1;
                        selectedDialogSubIndex.value = -1;
                        ref.watch(sideBarController).expOpen = cdms[index].idx;
                        // if (cdms[index].submenus.isEmpty) {
                        //   Navigator.popUntil(context, (route) => route.isFirst);
                        // }
                        if (cdms[index].submenus.isEmpty) {
                          // ref.watch(sideBarController).openIndex = -1;
                          // ref.watch(sideBarController).notifyListeners();
                          // print("ref.watch(sideBarController).openIndex ${ref.watch(sideBarController).openIndex}");

                          await Future.delayed(const Duration(milliseconds: 200));

                          ref.watch(sideBarController).openIndex = cdms[index].idx;
                          ref.watch(sideBarController).notifyListeners();
                          Navigator.popUntil(context, (route) => route.isFirst);
                          print("ref.watch(sideBarController).openIndex ${ref.watch(sideBarController).openIndex}");
                        } else {
                          if (prevIndex == selectedIndex) {
                            showMenu();
                          } else {
                            ref.watch(sideBarController).showMenu = true;
                            ref.watch(sideBarController).notifyListeners();
                          }
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(4),
                                  ),
                                  color: selectedIndex == index ? AppColor.drawerSelectedTile : Colors.transparent,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: cdms[index].icon,
                                )),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 12, right: 12),
            child: Divider(
              thickness: 2,
              color: Color(0XFF4D4D4D),
            ),
          ),
          subMenuDialogWidget(child: accountButton()),
          const SizedBox(
            height: 6,
          )
        ],
      ),
    );
  }

  /// widget shown on clicking user profile Icon sub menu
  Widget subMenuDialogWidget({required Widget child}) {
    return InkWell(
        // onHover: (value) {
        //   print("pageIndex ${ref.read(sideBarController).openIndex}");
        //   isSubDialogVisible.value = !isSubDialogVisible.value;
        // },
        onTap: () {
          print("pageIndex ${ref.read(sideBarController).openIndex}");
          isSubDialogVisible.value = !isSubDialogVisible.value;
        },
        child: child);
    // return SubMenuDialogWidget(
    //     selected: selectedDialogIndex,
    //     selectedSub: selectedDialogSubIndex,
    //     onChanged: (val) {
    //       print(
    //           "onChanged $val - prev selected = ${selectedDialogIndex.value}");
    //       selectedDialogIndex.value = val;
    //       selectedDialogSubIndex.value = -1;
    //     },
    //     onChangedSub: (val) {
    //       print(
    //           "onChangedSub $val - selected = ${selectedDialogSubIndex.value}");
    //       selectedDialogSubIndex.value = val;
    //
    //       var openIndex = ref.read(sideBarController).openIndex;
    //       print("Selected Sidebar before $openIndex");
    //
    //       ref.read(sideBarController).openIndex = val;
    //       ref.read(sideBarController).expOpen = val;
    //       // Navigator.of(context).pop();
    //       ref.watch(sideBarController).notifyListeners();
    //
    //       openIndex = ref.read(sideBarController).openIndex;
    //
    //       print("Selected Sidebar after $openIndex");
    //     },
    //     // context: context,
    //     child: child);
  }

  Widget invisibleSubMenus() {
    print(
        "isExpanded =${ref.watch(sideBarController).isExpanded}  showMenu = ${ref.watch(sideBarController).showMenu} index = ${ref.watch(sideBarController).expOpen}");
    return Container(
      // duration: const Duration(milliseconds: 100),
      color: Colors.transparent,
      width: ref.watch(sideBarController).isExpanded
          ? 0
          : ref.watch(sideBarController).showMenu
              ? 125
              : 0,
      child: Column(
        children: [
          Container(height: 95),
          Expanded(
            child: ListView.builder(
                itemCount: cdms.length,
                itemBuilder: (context, index) {
                  CDM cmd = cdms[index];

                  bool selected = selectedIndex == index;
                  bool isValidSubMenu = selected && cmd.submenus.isNotEmpty;

                  return subMenuWidget(cmd.submenus, isValidSubMenu);
                }),
          ),
        ],
      ),
    );
  }

  Widget controlButton() {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 30),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 40.px,
            width: 40.px,
            decoration: const BoxDecoration(
                color: Color(0XFF4D4D4D),
                borderRadius: BorderRadius.all(
                  Radius.circular(8),
                )),
            // child: Padding(
            //   padding:
            //       const EdgeInsets.only(left: 5, right: 5, top: 3, bottom: 3),
            //
            //   child: Image.asset('assets/logo/logo_login.png'),
            //   // child: Text(
            //   //   'UP',
            //   //   style: GoogleFonts.lato(
            //   //     textStyle: const TextStyle(
            //   //       fontSize: 26,
            //   //       fontWeight: AppSize.fw800,
            //   //       fontStyle: FontStyle.italic,
            //   //       color: Color(0XFFFF0026),
            //   //     ),
            //   //   ),
            //   // ),
            //
            //
            // ),
            child: Image.asset('assets/logo/logo_login.png'),
          ),
        ],
      ),
    );
  }

  Widget subMenuWidget(List<CDM> submenus, bool isValidSubMenu) {
    return Container(
      // duration: const Duration(milliseconds: 500),
      height: isValidSubMenu ? submenus.length.toDouble() * 45.5 : 45,
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: isValidSubMenu ? AppColor.complexDrawerBlueGrey : Colors.transparent,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(8),
            bottomRight: Radius.circular(8),
          )),
      child: ListView.builder(
          padding: const EdgeInsets.all(6),
          itemCount: isValidSubMenu ? submenus.length : 0,
          itemBuilder: (context, index) {
            CDM subMenu = submenus[index];
            return sMenuButton(subMenu, index == 0, index);
          }),
    );
  }

  Widget sMenuButton(CDM subMenu, bool isTitle, int index) {
    return InkWell(
      onTap: () async {
        ref.watch(sideBarController).openIndex = -1;
        ref.watch(sideBarController).notifyListeners();

        isSubDialogVisible.value = false;
        selectedDialogIndex.value = -1;
        selectedDialogSubIndex.value = -1;

        //await Future.delayed(const Duration(milliseconds: 200));

        setState(() {
          print("---> $index");
          selectedIndex = subMenu.idx;
        });
        Navigator.popUntil(context, (route) => route.isFirst);

        ref.watch(sideBarController).openIndex = subMenu.idx;

        ref.watch(sideBarController).expOpen = subMenu.idx;
        ref.watch(sideBarController).showMenu = false;
        ref.watch(sideBarController).notifyListeners();

        print("selectedIndex--->>$selectedIndex - ${subMenu.idx}");
      },
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
              color: ref.watch(sideBarController).openIndex == subMenu.idx ? Colors.red : Colors.transparent,
              borderRadius: const BorderRadius.all(
                Radius.circular(5),
              )),
          child: Padding(
            padding: const EdgeInsets.only(left: 8, top: 4, bottom: 4),
            child: Text(
              subMenu.title,
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: AppSize.fw700,
                  color: ref.watch(sideBarController).openIndex == subMenu.idx ? Colors.white : Colors.grey,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget accountButton({bool usePadding = true}) {
    return Padding(
      padding: EdgeInsets.all(usePadding ? 8 : 0),
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.white70,
          image: const DecorationImage(
            image: AssetImage('assets/images/profile_image.jpeg'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(50),
        ),
      ),
    );
  }

  Widget accountTile() {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: subMenuDialogWidget(
              child: ListTile(
                contentPadding: const EdgeInsets.only(left: 12),
                leading: accountButton(usePadding: false),
                title: Text(
                  ceName,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: AppSize.fw600,
                      color: Colors.white,
                    ),
                  ),
                ),
                subtitle: Text(
                  ceEmail,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: AppSize.fw400,
                      color: Color(0XFFB3B3B3),
                    ),
                  ),
                ),
              ),
            ),
          ),
          InkWell(
              onTap: () async {
                String refreshToken = await SharedPrefUtils.getString(UserDetails.refreshToken) ?? "";
                print("RefreshToke______$refreshToken");
                setState(() {
                  getLogoutCall(refreshToken);
                  // SharedPrefUtils.clearData();
                });

                print('logout');
              },
              child: const Icon(
                Icons.logout,
                color: Colors.grey,
              )),
          const SizedBox(
            width: 13,
          )
        ],
      ),
    );
  }

  void expandOrShrinkDrawer() {
    print("befoe ===== >> ${ref.watch(sideBarController).isExpanded}");

    ref.watch(sideBarController).isExpanded = !ref.watch(sideBarController).isExpanded;

    print("after ===== >> ${ref.watch(sideBarController).isExpanded}  ---1 ${ref.watch(sideBarController).expOpen}");

    if (ref.watch(sideBarController).isExpanded) {
      ref.watch(sideBarController).showMenu = false;
    }
    if (!ref.watch(sideBarController).isExpanded) {
      print("object ==?>> ${ref.watch(sideBarController).showMenu}");

      if (ref.watch(sideBarController).expOpen == -2) {
        ref.watch(sideBarController).showMenu = true;
      } else {
        ref.watch(sideBarController).showMenu = false;
      }
    }

    print("show menu ${ref.watch(sideBarController).showMenu}");

    ref.watch(sideBarController).notifyListeners();
  }

  void showMenu() {
    ref.watch(sideBarController).showMenu = !ref.watch(sideBarController).showMenu;

    ref.watch(sideBarController).notifyListeners();
  }

  List<CDM> cdms = [
    CDM(
        const Icon(
          Icons.grid_view_rounded,
          color: Colors.white,
        ),
        "Dashboard",
        [],
        0),
    /*CDM(
        const Icon(
          Icons.account_circle_outlined,
          color: Colors.white,
        ),
        "Index of CEs", //removed  "Index of CEs(000)"
        [
          CDM(
              const Icon(
                Icons.grid_view,
                color: Colors.white,
              ),
              "Index of CEs",
              [],
              1),
          CDM(
              const Icon(
                Icons.grid_view,
                color: Colors.white,
              ),
              "Initiate a CE mapping",
              [],
              2),
          CDM(
              const Icon(
                Icons.grid_view,
                color: Colors.white,
              ),
              "Initiate a Temporarily CE mapping",
              [],
              3),
          CDM(
              const Icon(
                Icons.grid_view,
                color: Colors.white,
              ),
              "Index of Temporarily Mapped CEs",
              [],
              4)
        ],
        -2),*/
    /*CDM(
        const Image(
          width: 22,
          height: 22,
          image: Svg('assets/images/atm.svg'),
        ),
        "Index of ATM", //"Index of ATM (000)"
        [],
        5),*/
    CDM(
        const Image(
          width: 22,
          height: 22,
          image: Svg('assets/images/atm.svg'),
        ),
        "Index of ATM",
        [],
        1),
    CDM(
        const Image(
          width: 22,
          height: 22,
          image: Svg('assets/images/ticket.svg'),
        ),
        "Tickets", //"Tickets (000)"
        [
          CDM(
              const Icon(
                Icons.grid_view,
                color: Colors.white,
              ),
              "All Tickets",
              //replace Breakdown (00)
              List<CDM>.generate(
                10,
                (counter) => CDM(
                    const Icon(
                      Icons.grid_view_rounded,
                      color: Colors.white,
                    ),
                    "$counter",
                    [],
                    0),
              ),
              6),
        ],
        -2),

    // CDM(
    //     const Image(
    //       width: 22,
    //       height: 22,
    //       image: Svg('assets/images/atm.svg'),
    //     ),
    //     "My Scorecard",
    //     [],
    //     16),

    // CDM(
    //     const Image(
    //       width: 22,
    //       height: 22,
    //       image: Svg('assets/images/atm.svg'),
    //     ),
    //     "My Scorecard",
    //     [],
    //     16),
    // CDM(
    //     const Image(
    //       width: 22,
    //       height: 22,
    //       image: Svg('assets/images/atm.svg'),
    //     ),
    //     "Team Leaderboard",
    //     [],
    //     17),

    ///This functionality will be discontinued.
    // CDM(
    //      Image(
    //       width: 22,
    //       height: 22,
    //       color: AppColor.whiteColor,
    //       image: Image.asset('assets/images/reports_icon.png',color: AppColor.whiteColor,).image,
    //     ),
    //     "Report", //"Tickets (000)"
    //     [
    //       CDM(
    //           const Icon(
    //             Icons.grid_view,
    //             color: Colors.white,
    //           ),
    //           "Report",
    //           //replace Breakdown (00)
    //           List<CDM>.generate(10,(counter) => CDM(
    //               const Icon(
    //                 Icons.summarize_rounded,
    //                 color: Colors.white,
    //               ),
    //               "$counter",
    //               [],
    //               1),),
    //           7),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Time Out Tickets",//"Service (00)"
    //       //     [],
    //       //     6),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Updated tickets",//"Updated (00)"
    //       //     [],
    //       //     6),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Closed tickets (00)",//"Updated (00)"
    //       //     [],
    //       //     6),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Ticket History (00000)",//"Updated (00)"
    //       //     [],
    //       //     6)
    //     ],
    //     -2),

    /*
     After production uncomment it
      */

    // CDM(
    //     Image(
    //       width: 22,
    //       height: 22,
    //       color: AppColor.whiteColor,
    //       image: Image.asset('assets/images/reports_icon.png',color: AppColor.whiteColor,).image,
    //     ),
    //     "Bulk Upload", //"Tickets (000)"
    //     [
    //       CDM(
    //           const Icon(
    //             Icons.grid_view,
    //             color: Colors.white,
    //           ),
    //           "Bulk Upload",
    //           //replace Breakdown (00)
    //           List<CDM>.generate(10,(counter) => CDM(
    //               const Icon(
    //                 Icons.summarize_rounded,
    //                 color: Colors.white,
    //               ),
    //               "$counter",
    //               [],
    //               1),),
    //           8),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Time Out Tickets",//"Service (00)"
    //       //     [],
    //       //     6),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Updated tickets",//"Updated (00)"
    //       //     [],
    //       //     6),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Closed tickets (00)",//"Updated (00)"
    //       //     [],
    //       //     6),
    //       // CDM(
    //       //     const Icon(
    //       //       Icons.grid_view,
    //       //       color: Colors.white,
    //       //     ),
    //       //     "Ticket History (00000)",//"Updated (00)"
    //       //     [],
    //       //     6)
    //     ],
    //     -2),
    /*CDM(const Image(image: Svg('assets/images/file.svg'), color: Colors.white),
        "Reports", [], 9),*/
  ];

  initData() async {
    String firstName = await SharedPrefUtils.getString(UserDetails.userFirstName) ?? "";
    String lastName = await SharedPrefUtils.getString(UserDetails.userLastName) ?? "";
    String ceEmailTemp = await SharedPrefUtils.getString(UserDetails.userEmail) ?? "";
    setState(() {
      ceName =
          '${firstName.substring(0, 1).toUpperCase() + firstName.substring(1)} ${lastName.substring(0, 1).toUpperCase() + lastName.substring(1)}';
      ceEmail = ceEmailTemp;
    });
  }
}
