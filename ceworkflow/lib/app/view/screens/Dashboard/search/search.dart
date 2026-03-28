import 'package:ceworkflow/Controllers/telemetry/telemetry_controller.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/search/tabs/atmid_tab_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/search/tabs/bank_tab_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/search/tabs/location_tab_widget.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/search/tabs/tickets_tab_widget.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/bottomNavigationBarViewModel/bottomNavigationBar_view_model.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Search_screen_Controllers/search_screen_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../models/telemetry/telemetry_model.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  String _selectedChip = 'Tickets';

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter some text';
    }
    return null;
  }

  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.initState();
    ref
        .read(searchScreenController)
        .textEditingController.clear();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(searchScreenController).getTicketScreen(ref);
      if (ref.watch(homeScreenController).apiCallStart != false) {
        ref.watch(homeScreenController).stopTimer();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final lpc = ref.watch(languageProvider);
    final dashboardScreenLtResponse = lpc.dashboardScreenLtResponse;
    return SafeArea(
      child: Scaffold(
          backgroundColor: CeColors.backgroundColor,
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            leading: GestureDetector(
              onTap: ()
              {
                ref.read(telemetryServiceController).collectEvent(CollectEvents(
                    screen: "Search Screen",
                    action: "Taped on back button"
                ));
                ref.watch(bottomNavigationBarViewModelProvider).selectedIndex = 0;
                ref.watch(bottomNavigationBarViewModelProvider).notifyListeners();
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
              'Search',
                style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
            ),
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(120),
              child: Column(
                children: [
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: CeColors.borderColor)),
                    margin: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                    child: TextFormField(
                      enabled: !ref.watch(searchScreenController).isLoader,
                      controller: ref
                          .read(searchScreenController)
                          .textEditingController,
                      onChanged: (value) {
                        ref.read(telemetryServiceController).collectEvent(CollectEvents(
                            screen: "Search Screen",
                            action: "Taped on search bar with text item $value"
                        ));
                        if (_selectedChip == 'Tickets') {
                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                              screen: "Search Screen",
                              action: "Taped on search bar with ticket tab selected text item $value "
                          ));
                          ref
                              .read(searchScreenController)
                              .searchByTicket(value);
                        }
                        if (_selectedChip == 'ATM ID') {
                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                              screen: "Search Screen",
                              action: "Taped on search bar with ATM ID tab selected text item $value "
                          ));
                          ref
                              .read(searchScreenController)
                              .searchByAtmId(value);
                        }
                        if (_selectedChip == 'Bank') {
                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                              screen: "Search Screen",
                              action: "Taped on search bar with BANK tab selected text item $value "
                          ));
                          ref
                              .read(searchScreenController)
                              .searchByBank(value);
                        }
                        if (_selectedChip == 'Location') {
                          ref.read(telemetryServiceController).collectEvent(CollectEvents(
                              screen: "Search Screen",
                              action: "Taped on search bar with Location tab selected text item $value "
                          ));
                          ref
                              .read(searchScreenController)
                              .searchByLocation(value);
                        }

                        ref.watch(searchScreenController).notifyListeners();
                      },
                      decoration: InputDecoration(
                        hintText: 'Search',
                        border: InputBorder.none,
                          prefixIcon: Icon(
                            Icons.search,
                            size: 20.sp,
                          ),
                          hintStyle: TextStyleWrapper.textStyle400(color: CeColors.grayColor,fontSize: 15.sp)
                      ),
                      validator: _validateInput,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            height: 50.0,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                ChoiceChip(
                                  label: Text(
                                    'Tickets',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: _selectedChip == 'Tickets'
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                  selected: _selectedChip == 'Tickets',
                                  onSelected: (isSelected) {
                                    setState(() {
                                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                          screen: "Search Screen",
                                          action: "Taped on tickets tab"
                                      ));
                                      ref
                                          .watch(searchScreenController)
                                          .textEditingController
                                          .text = '';
                                      ref
                                          .watch(searchScreenController).ticketList = [];
                                      ref
                                          .watch(searchScreenController).notifyListeners();
                                      _selectedChip = isSelected ? 'Tickets' : '';
                                    });
                                  },
                                  showCheckmark: false,
                                  backgroundColor: Color(0xFFF2F2F2),
                                  selectedColor: Colors.red,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.0, vertical: 8.0),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide.none,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                ChoiceChip(
                                  label: Text(
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAtmId, 'ATM ID')}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: _selectedChip == 'ATM ID'
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                  selected: _selectedChip == 'ATM ID',
                                  onSelected: (isSelected) {
                                    setState(() {
                                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                          screen: "Search Screen",
                                          action: "Taped on ATM id tab"
                                      ));
                                      ref
                                          .watch(searchScreenController)
                                          .textEditingController
                                          .text = '';

                                      _selectedChip = isSelected ? 'ATM ID' : '';
                                    });
                                  },
                                  showCheckmark: false,
                                  backgroundColor: Colors.grey[200],
                                  selectedColor: Colors.red,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.0, vertical: 8.0),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide.none,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                ChoiceChip(
                                  label: Text(
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmBank, 'Bank')}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: _selectedChip == 'Bank'
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                  selected: _selectedChip == 'Bank',
                                  onSelected: (isSelected) {
                                    setState(() {
                                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                          screen: "Search Screen",
                                          action: "Taped on bank tab"
                                      ));
                                      ref
                                          .watch(searchScreenController)
                                          .textEditingController
                                          .text = '';

                                      _selectedChip = isSelected ? 'Bank' : '';
                                    });
                                  },
                                  showCheckmark: false,
                                  backgroundColor: Colors.grey[200],
                                  selectedColor: Colors.red,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.0, vertical: 8.0),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide.none,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                ChoiceChip(
                                  label: Text(
                                    '${lpc.getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardAssignedAtmsLocation, 'Location')}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        color: _selectedChip == 'Location'
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                  selected: _selectedChip == 'Location',
                                  onSelected: (isSelected) {
                                    setState(() {
                                      ref.read(telemetryServiceController).collectEvent(CollectEvents(
                                          screen: "Search Screen",
                                          action: "Taped on location tab"
                                      ));
                                      ref
                                          .watch(searchScreenController)
                                          .textEditingController
                                          .text = '';

                                      _selectedChip = isSelected ? 'Location' : '';
                                    });
                                  },
                                  showCheckmark: false,
                                  backgroundColor: Colors.grey[200],
                                  selectedColor: Colors.red,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.0, vertical: 8.0),
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide.none,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),

                ref.watch(searchScreenController).isLoader ?
                Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SmallCircularLoader(),

                            SizedBox(height: 2.h,),

                            Text(
                              "Please wait while fetching data.."
                            )
                          ],
                        ),
                      ),
                    ) :
                Expanded(
                    child: CardWidget(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Column(
                          children: [
                          SizedBox(
                            height: 10,
                          ),

                          if (_selectedChip == "") Container(),

                          if (_selectedChip == "Tickets")
                            TicketsTabWidget(),
                          if (_selectedChip == "ATM ID")
                            Expanded(child: AtmidTabWidget()),
                          if (_selectedChip == "Bank")
                            Expanded(child: BankTabWidget()),
                          if (_selectedChip == "Location")
                            Expanded(child: LocationTabWidget()),

                          // Expanded(child: AssignedAtmTabWidget()),
                                            ],
                                          ),
                      ),
                    ),
                    ),


              ],
            ),
          )),
    );
  }
}
