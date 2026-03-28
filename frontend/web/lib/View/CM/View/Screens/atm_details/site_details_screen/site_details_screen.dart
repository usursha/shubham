import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/app_parent_widget.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/models/site_data_model.dart';

import '../../../../../../Utils/Constants/size.dart';
import '../../../../riverpod_controllers.dart';

class SiteDetailsScreen extends ConsumerStatefulWidget {
  const SiteDetailsScreen({super.key});

  @override
  ConsumerState<SiteDetailsScreen> createState() => _SiteDetailsScreenState();
}

class _SiteDetailsScreenState extends ConsumerState<SiteDetailsScreen> {
  var showProgress = true;
  String formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return "NA";
    }

    try {
      DateTime date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy').format(date).toUpperCase();
    } catch (e) {
      return "NA"; // Handle invalid date formats
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashBoardRaisedTicketCount =
        ref.watch(ceAtmDetailsSiteVisitController).dashboardCMSynopsisDetails;
    String dashBoardRaisedTicketCountMain = dashBoardRaisedTicketCount;
    // final siteDetailsData = jsonDecode(dashBoardRaisedTicketCountMain);

    print(
        'Abhishek >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> $dashBoardRaisedTicketCount');
    SiteDataModel siteDataModel =
        siteDataModelFromJson(dashBoardRaisedTicketCount);
    print("siteDataModel.closureDate${siteDataModel.closureDate}");

    return AppParentWidget(
      safeAreaTop: true,
      resizeToAvoidBottomInset: true,
      bgColor: /*const Color(0xffF2F2F2)*/ AppColor.whiteColor,
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: showProgress
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SmallCircularLoader(
                    //color: AppColor.redColor,
                    ),
                Text(
                  " please wait while we are fetching data... ",
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
              ],
            )
          : ListView(
              scrollDirection: Axis.vertical,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              children: [
                headerWidget(title: "ATM Details:"),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.pink,
                  child: Row(
                    children: [
                      contentWidget(
                          title: 'ATM ID',
                          subTitle: siteDataModel.atmId ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'ATM VPI ID',
                          subTitle: siteDataModel.atmId ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'PSID',
                          subTitle: siteDataModel.psid.isEmpty
                              ? "NA"
                              : siteDataModel.psid ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'PAID', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'ATM Serial Number',
                          subTitle: siteDataModel.serialNo.isEmpty
                              ? "NA"
                              : siteDataModel.serialNo ?? "-"),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.red,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      contentWidget(
                          title: 'Bank Account/WLA',
                          subTitle: siteDataModel.bankAccount.isEmpty
                              ? "NA"
                              : siteDataModel.bankAccount ?? "-"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'Sourcing Strategy', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'Site Type', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'Site Classification', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'Site Category',
                          subTitle: siteDataModel.siteCategory.isEmpty
                              ? "NA"
                              : siteDataModel.siteCategory ?? "-")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.green,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      contentWidget(title: 'Project Type', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'ATM/CRM/UPI', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'ATM OEM', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'Tech Live Date',
                          subTitle:
                              formatDate(siteDataModel.techLiveDate) ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'Cash Live Date', subTitle: "NA")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      contentWidget(title: 'ATM Handover Date', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'Closure Date',
                          subTitle: siteDataModel.closureDate.isEmpty ||
                                  siteDataModel.closureDate == "-" ||
                                  siteDataModel.closureDate == null
                              ? "NA"
                              : siteDataModel.closureDate ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Divider(
                  height: 2,
                  thickness: 2,
                  color: Color(0xffF2F2F2),
                ),
                const SizedBox(
                  height: 16,
                ),

                ///Location Details
                headerWidget(title: "Location Details"),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contentWidget(
                          title: 'Address',
                          subTitle: siteDataModel.address ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'City', subTitle: siteDataModel.city ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'PinCode',
                          subTitle: siteDataModel.pincode.isEmpty
                              ? "NA"
                              : siteDataModel.pincode ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'District',
                          subTitle: siteDataModel.district ?? ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'State', subTitle: siteDataModel.state ?? "NA")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contentWidget(
                          title: 'Site Latitude',
                          subTitle: siteDataModel.siteLatitude ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'Site Longitude',
                          subTitle: siteDataModel.siteLongitude ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'Circle',
                          subTitle: siteDataModel.circle ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: "")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Divider(
                  height: 2,
                  thickness: 2,
                  color: Color(0xffF2F2F2),
                ),
                const SizedBox(
                  height: 16,
                ),

                ///Parent Branch Details
                headerWidget(title: "Parent Branch Details"),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contentWidget(
                          title: 'Address',
                          subTitle: siteDataModel.address.isEmpty
                              ? "NA"
                              : siteDataModel.address ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'City',
                          subTitle: siteDataModel.city.isEmpty
                              ? "NA"
                              : siteDataModel.city ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'PinCode',
                          subTitle: siteDataModel.pincode.isEmpty
                              ? "NA"
                              : siteDataModel.pincode ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'District',
                          subTitle: siteDataModel.district.isEmpty
                              ? "NA"
                              : siteDataModel.district ?? "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'State', subTitle: siteDataModel.state ?? "NA")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contentWidget(
                          title: 'Circle',
                          subTitle: siteDataModel.circle.isEmpty
                              ? "NA"
                              : siteDataModel.circle ?? "-"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: "")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Divider(
                  height: 2,
                  thickness: 2,
                  color: Color(0xffF2F2F2),
                ),
                const SizedBox(
                  height: 16,
                ),

                ///Site Details As Per Customer Records
                headerWidget(title: "Site Details As Per Customer Records"),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contentWidget(title: 'Site Name', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'Site Access Hours', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: ""),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: "")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Divider(
                  height: 2,
                  thickness: 2,
                  color: Color(0xffF2F2F2),
                ),
                const SizedBox(
                  height: 16,
                ),

                ///Landlord Details
                headerWidget(title: "Landlord Details"),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  //color: Colors.orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      contentWidget(title: 'Landlord Name', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(
                          title: 'City',
                          subTitle: siteDataModel.city.isEmpty
                              ? "NA"
                              : siteDataModel.city ?? "-"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'Contact Number', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: 'Email ID', subTitle: "NA"),
                      const SizedBox(
                        width: 16,
                      ),
                      contentWidget(title: '', subTitle: "")
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Divider(
                  height: 2,
                  thickness: 2,
                  color: Color(0xffF2F2F2),
                ),
              ],
            ),
    );
  }

  Widget getSubHeaderText(String title,
      {Color color = AppColor.blackColor, bool isOnTapEnabled = true}) {
    return Tooltip(
      message: "double tap to copy",
      textAlign: TextAlign.right,
      preferBelow: false,
      excludeFromSemantics: false,
      verticalOffset: 10,
      child: InkWell(
        onDoubleTap: () {
          Clipboard.setData(ClipboardData(text: title));
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Copied to clipboard')),
          );
        },
        child: Text(
          '$title',
          textAlign: TextAlign.start,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 16,
              letterSpacing: -0.4,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 5), () {
      setState(() {
        showProgress = false;
      });
    });
    super.initState();
  }

  Widget headerWidget({required String title}) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0),
      child: Text(
        title,
        style: GoogleFonts.lato(
          textStyle: const TextStyle(
            fontSize: 17,
            letterSpacing: -0.4,
            fontWeight: AppSize.fw600,
            color: Color(0XFF2D2D2D),
          ),
        ),
      ),
    );
  }

  Widget contentWidget({required String title, required String subTitle}) {
    return Expanded(
      child: Container(
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        ////color: Colors.grey,
        child: ListTile(
            title: Text(
              title,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: AppSize.fw400,
                  letterSpacing: -0.4,
                  color: Color(0XFF737373),
                ),
              ),
            ),
            subtitle: (subTitle == "NA" || subTitle == "")
                ? Text(
                    subTitle,
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: AppSize.fw600,
                        letterSpacing: -0.4,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  )
                : getSubHeaderText(subTitle)),
      ),
    );
  }
}
