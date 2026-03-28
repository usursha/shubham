import 'dart:convert';
import 'dart:developer';
import 'dart:ui';
import 'package:another_flushbar/flushbar_helper.dart';
import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:typed_data';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/dropdown_wrapper.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/scaffold_wrapper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/common_drop_down2.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/text_loader.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/constants.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/sidebar_stack_container/sidebar_stack_container.dart';
import 'package:ops360/View/CM/Controllers/side_bar_controller.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/remark_history_screen.dart';
import 'package:ops360/View/CM/View/Screens/CE_Details/Widgets/ticket_history_screen.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/current_uptime_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/machines_widget.dart';
import 'package:ops360/View/CM/View/Screens/Home/Widget/Charts_Card_Widgets/ticket_raised_widget.dart';
import 'package:ops360/View/CM/View/Sidebar/cm_sidebar_widget.dart';
import 'package:ops360/View/CM/model/ticket_creation_details_model.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/core/routing/route_names.dart';
import 'package:ops360/models/get_ticket_deatils_model.dart';
import 'package:ops360/models/ticket_allocation_details_model.dart' as tadm;
import 'package:ops360/models/ticket_eta_document_model.dart';
import 'package:ops360/Common_Widgets/dual_buttons.dart';
import 'package:ops360/Data/Remote/Network/retrofit/api_calls.dart';
import 'package:ops360/models/eta_travel_model.dart';

@RoutePage()
class TicketDetailsBreakdownScreen extends ConsumerStatefulWidget {
  static String route = "TicketDetailsBreakdownScreen";

  TicketDetailsBreakdownScreen({
    super.key,
    @queryParam this.isFromTicketDetails = false,
    @queryParam this.ticketNo = '',
    @queryParam this.atmId = '',
    @queryParam this.valueData = '',
    @queryParam this.flagStatus = -1,
    @queryParam this.enableFlagIcon = true,
    @queryParam this.userId = '',
    @queryParam this.ceName = '',
    @queryParam this.lastUpdatedDate = '',
  });
  final String ticketNo;
  final String atmId;
  final bool isFromTicketDetails;
  final bool enableFlagIcon;
  final String? valueData;
  int flagStatus;

  // this params are for back navigation of the screen in web
  final String userId;
  final String ceName;
  final String lastUpdatedDate;

  @override
  _TicketDetailsBreakdownScreenState createState() => _TicketDetailsBreakdownScreenState();
}

class _TicketDetailsBreakdownScreenState extends ConsumerState<TicketDetailsBreakdownScreen> {
  TicketDetailsModel? breakDownTicket;
  bool isTicketDataFetched = true;
  bool isTicketAllocationDetailsLoaded = false;
  bool _isTicketCreationDetailsLoaded = false;
  bool ticketDownloadLoader = true;
  List<TicketEtaDocumentModel> ticketDownloadList = [];
  EtaTravelModel? etaTravelModel;
  bool etaTravelloadLoader = true;
  String userName = '';
  String loginTime = '';
  String bankName = '';
  TextEditingController commentController = TextEditingController();
  ScrollController scrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  ScrollController allocationScrollController = ScrollController(initialScrollOffset: -1, keepScrollOffset: true);
  List<String> ownerList = [];
  List<String> subCallTypeList = [];
  List<String> customerList = [];
  var selectedOwner = "";
  var selectedSubCallType = "";
  var selectedCustomer = "";
  bool isOwnerListLoaded = false;
  bool isSubCallTypeLoaded = false;
  bool isCustomerListLoaded = false;
  List<bool> subCallTypeEnableList = [];
  bool isSubCallTypeEnable = false;
  DateTime _selectedDate = DateTime.now();
  String? selectedNewDate;
  String? _selectedTime;
  TimeOfDay? _selectedTimeOfDay;
  String? _apiSelectedTime;
  bool isFlagStatusLoaded = false;
  bool isEnableControllers = false;

  updateFlagStatus({required String userName, required String ticketNumber, required int flagStatus}) async {
    Map<String, dynamic> map = {"ceUserId": userName, "ticketNumber": ticketNumber, "flagStatus": flagStatus};
    isFlagStatusLoaded = true;
    final getNumberOfCes = await TicketsApi.updateFlagStatus(requestBody: map);

    print("getNumberOfCes >>>>>>>>>>>>>>>>>>: $getNumberOfCes");
    if (getNumberOfCes == null) {
      //Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    final result = jsonDecode(getNumberOfCes);

    setState(() {
      isFlagStatusLoaded = false;
    });

    return result["flagStatus"];
  }

  ///for testing purpose
  List<String> itemsList = ["sachin", "Kumar", "Upadhyay"];
  tadm.TicketAllocationDetailsResponseModel? _ticketAllocationDetailsResponseModel;

  TicketCreationDetailsResponse? _ticketCreationDetailsResponse;

  bool _isLoader = false;

  ///doc upload 1727
  List<PlatformFile> uploadedFiles = [];
  double totalSize = 0.0;
  void pickFile() async {
    // Open file picker
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpeg', 'png', 'pdf', 'mp4'], // Allowed file types
      allowMultiple: false, // Single file at a time
    );

    if (result != null) {
      PlatformFile pickedFile = result.files.single;
      Uint8List fileBytes = pickedFile.bytes!;
      double fileSize = fileBytes.lengthInBytes / (1024 * 1024);

      // Validate file size
      if (fileSize > 20) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("File size must not exceed 20MB.")),
        );
        return;
      }

      // Validate number of files
      if (uploadedFiles.length >= 5) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("You can upload up to 5 files only.")),
        );
        return;
      }

      // Validate total size of all files
      if (totalSize + fileSize > 20) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Total size of all files must not exceed 20MB.")),
        );
        return;
      }

      // Add file to list
      setState(() {
        uploadedFiles.add(pickedFile);
        totalSize += fileSize;
      });
    }
  }

  void removeFile(int index) {
    setState(() {
      Uint8List fileBytes = uploadedFiles[index].bytes!;
      double fileSize = fileBytes.lengthInBytes / (1024 * 1024); // Update total size
      totalSize -= fileSize;
      uploadedFiles.removeAt(index);
    });
  }

  Widget buildFilePreview(PlatformFile file) {
    String extension = file.name.split('.').last;
    if (['jpeg', 'png'].contains(extension)) {
      // For image files, return an image preview
      return Image.memory(
        file.bytes!,
        width: 20,
        height: 20,
        fit: BoxFit.cover,
      );
    } else if (extension == 'pdf') {
      // Return a PDF icon for PDF files
      return Icon(Icons.picture_as_pdf, size: 20, color: Colors.red);
    } else if (extension == 'mp4') {
      // Return a video icon for MP4 files
      return Icon(Icons.video_library, size: 20, color: Colors.blue);
    }
    return Icon(Icons.file_present, size: 20, color: Colors.grey); // Default file icon
  }

  Map<String, dynamic> _buildRequestBody() {
    Map<String, dynamic> requestBody = {
      "ticketNumber": widget.ticketNo,
      "atmid": widget.atmId,
      "internalRemark": commentController.text,
      "owner": selectedSubCallType,
      "subcallType": selectedOwner,
      "customerRemark": selectedCustomer,
      "createdBy": userName,
      "lastModifiedBy": userName,
      "etaDateTime": "${selectedNewDate} ${_selectedTime}",
      "etaDocumentDto": _buildDocumentBody()
    };
    print("RequesBody$requestBody");
    // Add etaDocumentDto only if there are uploaded files
    // if (uploadedFiles.isNotEmpty) {
    //   requestBody["etaDocumentDto"] = _buildDocumentBody();
    //   print("RequesBodywithdoc${requestBody["etaDocumentDto"]}");
    // }

    return requestBody;
  }

  Map<String, dynamic> _buildDocumentBody() {
    Map<String, dynamic> documentBody = {
      "document": "",
      "documentName": "",
      "document1": "",
      "document1Name": "",
      "document2": "",
      "document2Name": "",
      "document3": "",
      "document3Name": "",
      "document4": "",
      "document4Name": ""
    };

    // If files are uploaded, replace the placeholders with actual content
    for (int i = 0; i < uploadedFiles.length; i++) {
      PlatformFile selectedFile = uploadedFiles[i];

      // Convert file bytes to Base64
      String base64Content = base64Encode(selectedFile.bytes!);

      // Dynamically populate the document fields
      documentBody["document${i + 1}"] = base64Content;
      documentBody["document${i + 1}Name"] = selectedFile.name;
    }

    return documentBody;
  }

  String latestDate = "NA";
  String latestTime = "NA";

  // getLatestDate() async{
  //   if(breakDownTicket!.etaDateTime == null || breakDownTicket!.etaDateTime.isEmpty){
  //     latestDate = "NA";
  //     latestTime = "NA";
  //   }
  //   else{
  //     // Parse the string to a DateTime object
  //     DateTime parsedDateTime = DateTime.parse(breakDownTicket!.etaDateTime);
  //
  //     // Format the DateTime to the required format
  //     latestDate = DateFormat("dd-MMM-yyyy").format(parsedDateTime);
  //     latestTime = DateFormat("hh:mm a").format(parsedDateTime);
  //
  //     //return "$formattedDate, $formattedTime";
  //
  //
  //   }
  // }

  @override
  void initState() {
    //selectedItem = itemsList[0];
    fetchTicketData();
    ticketAllocationDetails();
    ticketCreationDetails();
    getTicketETADocuments();
    getTicketETATravelDetails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final breakDownTicket = jsonDecode(breakDownTicketResponse);

    return ResponsiveSizer(
        context: context,
        builder: (context, orientation, screenType) {
          return Scaffold(
            backgroundColor: const Color(0XFFF2F2F2),
            body: isTicketDataFetched
                ? const TextLoaderWidget()

                // SizedBox(
                //   width: MediaQuery.of(context).size.width -
                //       (ref.watch(sideBarController).isExpanded
                //           ? 260
                //           : ref.watch(sideBarController).showMenu
                //           ? 200
                //           : 110),
                //   height: MediaQuery.of(context).size.height,
                //   child: const TextLoaderWidget(),
                // )
                : SizedBox(
                    child: RawScrollbar(
                      thumbVisibility: true,
                      controller: scrollController,
                      thumbColor: Colors.grey[800],
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5, right: 20, top: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            print("back button pressed ${context.router.currentUrl}");
                                            if (context.router.currentUrl.contains(RouteNames.dashboardShell) ||
                                                context.router.currentUrl.contains(RouteNames.indexOfAtmShell)) {
                                              print("Dashbord or index of atm found");
                                              context.router.navigate(AtmDetailsRoute(
                                                atmId: widget.atmId,
                                                ceName: widget.ceName,
                                                lastUpdatedDate: widget.lastUpdatedDate,
                                                userId: widget.userId,
                                              ));
                                              return;
                                            }
                                            if (context.router.currentUrl.contains(RouteNames.allTicketsShell)) {
                                              context.router.navigate(const AllTicketsRoute());
                                              return;
                                            }

                                            context.router.back();
                                            // context.router.maybePop(widget.valueData);
                                            // context.router.replace(route)
                                            // Navigator.of(context).pop(widget.valueData);
                                          },
                                          child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: Colors.black.withOpacity(0.1),
                                                      blurRadius: 3.0,
                                                      offset: const Offset(0.0, 1.0)),
                                                ],
                                                borderRadius: const BorderRadius.all(
                                                  Radius.circular(100),
                                                ),
                                              ),
                                              child: const Padding(
                                                padding: EdgeInsets.all(6.0),
                                                child: Icon(Icons.arrow_back_ios_new_rounded,
                                                    size: 16, color: ColorWrapper.primaryColor),
                                              )),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            _isTicketCreationDetailsLoaded
                                                ? const SmallCircularLoader()
                                                : _ticketCreationDetailsResponse == null
                                                    ? const SizedBox()
                                                    : Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          getSubHeaderText("Ticket Number: ${widget.ticketNo}"),
                                                          Row(
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            children: [
                                                              _ticketCreationDetailsResponse?.createdBy == ""
                                                                  ? const SizedBox()
                                                                  : Text(
                                                                      "Logged by ${_ticketCreationDetailsResponse?.createdBy ?? ""} | Date: ",
                                                                      style: GoogleFonts.lato(
                                                                        textStyle: const TextStyle(
                                                                          fontSize: 15,
                                                                          letterSpacing: -0.4,
                                                                          fontWeight: AppSize.fw400,
                                                                          color: Color(0XFF2D2D2D),
                                                                        ),
                                                                      ),
                                                                    ),
                                                              Text(
                                                                _ticketCreationDetailsResponse?.createdTime ?? "",
                                                                style: GoogleFonts.lato(
                                                                  textStyle: const TextStyle(
                                                                    fontSize: 15,
                                                                    letterSpacing: -0.4,
                                                                    fontWeight: AppSize.fw400,
                                                                    color: Color(0XFFFF0026),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      !widget.enableFlagIcon
                                          ? const SizedBox()
                                          : widget.flagStatus == 1
                                              ? Column(
                                                  children: [
                                                    InkWell(
                                                      onTap: () async {
                                                        if (widget.flagStatus == 1) {
                                                          final result = await updateFlagStatus(
                                                              userName: widget.valueData!,
                                                              ticketNumber: widget.ticketNo,
                                                              flagStatus: widget.flagStatus == 1 ? 0 : 1);
                                                          if (result != null) {
                                                            widget.flagStatus = result;
                                                          }
                                                        }
                                                      },
                                                      child: Container(
                                                        height: 40.px,
                                                        width: 40.px,
                                                        padding: EdgeInsets.all(12.px),
                                                        decoration: BoxDecoration(
                                                          color: AppColor.whiteColor, // Background color of the circle
                                                          shape: BoxShape.circle, // Makes the container circular
                                                        ),
                                                        child: SvgPicture.asset("assets/images/flag_red.svg"),
                                                      ),
                                                    ),
                                                    Text("Flag",
                                                        style: GoogleFonts.lato(
                                                            letterSpacing: -0.4.px,
                                                            fontSize: 13.px,
                                                            fontWeight: AppSize.fw400,
                                                            color: AppColor.blackColor))
                                                  ],
                                                )
                                              : InkWell(
                                                  onTap: () async {
                                                    if (widget.flagStatus == 0) {
                                                      final result = await updateFlagStatus(
                                                          userName: widget.valueData!,
                                                          ticketNumber: widget.ticketNo,
                                                          flagStatus: widget.flagStatus == 1 ? 0 : 1);
                                                      if (result != null) {
                                                        widget.flagStatus = result;
                                                      }
                                                    }
                                                    setState(() {});
                                                  },
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        height: 40.px,
                                                        width: 40.px,
                                                        padding: EdgeInsets.all(12.px),
                                                        decoration: BoxDecoration(
                                                          color: AppColor.whiteColor, // Background color of the circle
                                                          shape: BoxShape.circle, // Makes the container circular
                                                        ),
                                                        child: SvgPicture.asset("assets/images/flag_grey.svg",
                                                            color: AppColor.greyLightColor),
                                                      ),
                                                      Text("Flag",
                                                          style: GoogleFonts.lato(
                                                              letterSpacing: -0.4.px,
                                                              fontSize: 13.px,
                                                              fontWeight: AppSize.fw400,
                                                              color: AppColor.blackColor))
                                                    ],
                                                  ),
                                                ),
                                      SizedBox(width: 12.px),
                                      Column(
                                        children: [
                                          Container(
                                            height: 40.px,
                                            width: 40.px,
                                            padding: EdgeInsets.all(12.px),
                                            decoration: BoxDecoration(
                                              color: AppColor.whiteColor, // Background color of the circle
                                              shape: BoxShape.circle, // Makes the container circular
                                            ),
                                            child: SvgPicture.asset(
                                              "assets/images/need_help.svg",
                                            ),
                                          ),
                                          Text("Need Help?",
                                              style: GoogleFonts.lato(
                                                  letterSpacing: -0.4.px,
                                                  fontSize: 13.px,
                                                  fontWeight: AppSize.fw400,
                                                  color: AppColor.blackColor))
                                        ],
                                      ),
                                    ],
                                  )
                                ],
                              ),
                              const Divider(
                                thickness: 0.5,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(
                                    "Below are the ticket details:",
                                    style: GoogleFonts.lato(
                                      textStyle: const TextStyle(
                                        fontSize: 15,
                                        letterSpacing: -0.4,
                                        fontWeight: AppSize.fw400,
                                        color: ColorWrapper.greyColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        // add all
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.black.withOpacity(0.1),
                                                  blurRadius: 3.0,
                                                  offset: const Offset(0.0, 1.0)),
                                            ],
                                            border: Border.all(color: ColorWrapper.onLayerPrimary, width: 0.2),
                                            borderRadius: const BorderRadius.all(
                                              Radius.circular(8),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Column(
                                              children: [
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Ticket Details",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 17,
                                                          fontWeight: AppSize.fw600,
                                                          letterSpacing: -0.4,
                                                          color: Color(0XFF2D2D2D),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: getCountcard('Problem',
                                                          '${breakDownTicket!.problem.isEmpty ? "NA" : breakDownTicket!.problem}'),
                                                    ),
                                                    Expanded(
                                                      child: getCountcard('Start Time',
                                                          '${breakDownTicket!.startTime.isEmpty ? "NA" : breakDownTicket!.startTime}'),
                                                    ),
                                                    Expanded(
                                                      child: getCountcard(
                                                          'Expected TAT',
                                                          breakDownTicket!.expectedTat != null
                                                              ? '${breakDownTicket!.expectedTat} ' + 'Hours'
                                                              : ''),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),

                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              flex: 2,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                        color: Colors.black.withOpacity(0.1),
                                                        blurRadius: 3.0,
                                                        offset: const Offset(0.0, 1.0)),
                                                  ],
                                                  border: Border.all(width: 0.2, color: ColorWrapper.onLayerPrimary),
                                                  borderRadius: const BorderRadius.all(
                                                    Radius.circular(8),
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(16.0),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              "ATM Details",
                                                              style: GoogleFonts.lato(
                                                                textStyle: const TextStyle(
                                                                  fontSize: 17,
                                                                  fontWeight: AppSize.fw600,
                                                                  letterSpacing: -0.4,
                                                                  color: Color(0XFF2D2D2D),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Row(
                                                            children: [
                                                              InkWell(
                                                                onTap: () {
                                                                  context.router.push(TicketHistoryRoute(
                                                                      atmId: widget.atmId,
                                                                      ticketNo: widget.ticketNo,
                                                                      enableFlagIcon: widget.enableFlagIcon,
                                                                      ceName: widget.ceName,
                                                                      lastUpdatedDate: widget.lastUpdatedDate,
                                                                      userId: widget.userId,
                                                                      isFromTicketDetails: widget.isFromTicketDetails,
                                                                      flagStatus: widget.flagStatus,
                                                                      valueData: widget.valueData ?? ''));
                                                                  // Navigator.of(context).push(MaterialPageRoute(
                                                                  //     builder: (context) => TicketHistoryScreen(
                                                                  //           widget.ticketNo,
                                                                  //           widget.atmId,
                                                                  //         )));
                                                                },
                                                                child: Padding(
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Text(
                                                                    "History",
                                                                    style: GoogleFonts.lato(
                                                                      textStyle: const TextStyle(
                                                                        fontSize: 16,
                                                                        decoration: TextDecoration.underline,
                                                                        decorationColor: Color(0XFFFF0026),
                                                                        letterSpacing: -0.4,
                                                                        fontWeight: AppSize.fw600,
                                                                        color: Color(0XFFFF0026),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 12,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                              flex: 1,
                                                              child: getCountcard("ATM ID ", "${widget.atmId}")),
                                                          Expanded(
                                                            flex: 1,
                                                            child: getCountcard(
                                                                'MTD Uptime', '${breakDownTicket!.mtdUptime}%'),
                                                          )
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 14,
                                                      ),
                                                      getCountcard("Bank name ",
                                                          "${breakDownTicket!.bankAccount.isEmpty ? "NA" : breakDownTicket!.bankAccount}"),

                                                      const SizedBox(
                                                        height: 14,
                                                      ),

                                                      getCountcard('Address',
                                                          '${breakDownTicket!.address.isEmpty ? "NA" : breakDownTicket!.address}'),
                                                      SizedBox(
                                                        height: 20,
                                                      ),
                                                      // Row(
                                                      //   crossAxisAlignment:
                                                      //       CrossAxisAlignment
                                                      //           .start,
                                                      //   mainAxisAlignment:
                                                      //       MainAxisAlignment
                                                      //           .start,
                                                      //   children: [
                                                      //     getCountcard(
                                                      //         'MTD Uptime',
                                                      //         '${breakDownTicket['mtdUptime'] ?? ""}%'),
                                                      //     const SizedBox(
                                                      //       width: 10,
                                                      //     ),
                                                      //     Expanded(
                                                      //       child: getCountcard(
                                                      //           'CRA',
                                                      //           '${breakDownTicket['cra'] ?? "NA"}'),
                                                      //     ),
                                                      //   ],
                                                      // ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                        color: Colors.black.withOpacity(0.1),
                                                        blurRadius: 3.0,
                                                        offset: const Offset(0.0, 1.0)),
                                                  ],
                                                  border: Border.all(color: ColorWrapper.onLayerPrimary, width: 0.2),
                                                  borderRadius: const BorderRadius.all(
                                                    Radius.circular(8),
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(16),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        "Vendor Details",
                                                        style: GoogleFonts.lato(
                                                          textStyle: const TextStyle(
                                                            fontSize: 17,
                                                            fontWeight: AppSize.fw600,
                                                            letterSpacing: -0.4,
                                                            color: Color(0XFF2D2D2D),
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 14,
                                                      ),
                                                      // getCountcard(
                                                      //     '${breakDownTicket['vendorDetails'][0]['type'] ?? "NA"}',
                                                      //     '${breakDownTicket['vendorDetails'][0]['name'] ?? "NA"}'),
                                                      Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: breakDownTicket!.vendorDetails.map((e) {
                                                          return Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                e.type,
                                                                style: GoogleFonts.lato(
                                                                    fontWeight: AppSize.fw400,
                                                                    fontSize: 15.px,
                                                                    letterSpacing: -0.4.px,
                                                                    color: AppColor.greyLightColor),
                                                              ),
                                                              Text(
                                                                e.name,
                                                                style: GoogleFonts.lato(
                                                                    fontWeight: AppSize.fw600,
                                                                    fontSize: 17.px,
                                                                    letterSpacing: -0.4.px,
                                                                    color: AppColor.blackColor),
                                                              )
                                                            ],
                                                          );
                                                        }).toList(),
                                                      ),

                                                      // const SizedBox(
                                                      //   height: 14,
                                                      // ),
                                                      // getCountcard('CRA',
                                                      //     '${breakDownTicket['cra'] ?? "NA"}'),
                                                      SizedBox(
                                                        height: 20,
                                                      )
                                                      // const SizedBox(
                                                      //   height: 5,
                                                      // ),
                                                      // Row(
                                                      //   crossAxisAlignment:
                                                      //       CrossAxisAlignment.start,
                                                      //   mainAxisAlignment:
                                                      //       MainAxisAlignment.start,
                                                      //   children: [
                                                      //     Expanded(
                                                      //       child: getCountcard('Network',
                                                      //           'TechConnect Solutions'),
                                                      //     ),
                                                      //   ],
                                                      // ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(
                                          height: 20,
                                        ),

                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.black.withOpacity(0.1),
                                                  blurRadius: 3.0,
                                                  offset: const Offset(0.0, 1.0)),
                                            ],
                                            border: Border.all(width: 0.3, color: ColorWrapper.onLayerPrimary),
                                            borderRadius: const BorderRadius.all(
                                              Radius.circular(10),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Column(
                                              children: [
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        "Channel Executives Remarks",
                                                        style: GoogleFonts.lato(
                                                          textStyle: const TextStyle(
                                                            fontSize: 17,
                                                            fontWeight: AppSize.fw600,
                                                            letterSpacing: -0.4,
                                                            color: Color(0XFF2D2D2D),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Row(
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            context.router.push(RemarkHistoryRoute(
                                                                ticketNo: widget.ticketNo,
                                                                atmId: widget.atmId,
                                                                enableFlagIcon: widget.enableFlagIcon,
                                                                ceName: widget.ceName,
                                                                lastUpdatedDate: widget.lastUpdatedDate,
                                                                userId: widget.userId,
                                                                isFromTicketDetails: widget.isFromTicketDetails,
                                                                flagStatus: widget.flagStatus,
                                                                valueData: widget.valueData ?? ''));
                                                            // Navigator.push(
                                                            //     context,
                                                            //     MaterialPageRoute(
                                                            //         builder: (context) => RemarkHistoryScreen(
                                                            //               widget.ticketNo,
                                                            //               widget.atmId,
                                                            //             )));
                                                          },
                                                          child: Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text(
                                                              "Remarks History",
                                                              style: GoogleFonts.lato(
                                                                textStyle: const TextStyle(
                                                                  fontSize: 16,
                                                                  decoration: TextDecoration.underline,
                                                                  decorationColor: Color(0XFFFF0026),
                                                                  fontWeight: AppSize.fw600,
                                                                  letterSpacing: -0.4,
                                                                  color: Color(0XFFFF0026),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 5,
                                                ),
                                                etaTravelloadLoader
                                                    ? SmallCircularLoader()
                                                    : Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              children: [
                                                                getCountcard(
                                                                    'Owner',
                                                                    breakDownTicket!.owner.isEmpty
                                                                        ? "NA"
                                                                        : breakDownTicket!.owner),
                                                                SizedBox(
                                                                  height: 8,
                                                                ),
                                                                getCountcard(
                                                                    'SubCallType',
                                                                    breakDownTicket!.subcallType.isEmpty
                                                                        ? "NA"
                                                                        : breakDownTicket!.subcallType),
                                                              ],
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: getCountcard('Customer Remark',
                                                                etaTravelModel?.customerRemark ?? "NA"),
                                                          ),
                                                          Expanded(
                                                            child: getCountcard('Internal Remark',
                                                                etaTravelModel?.internalRemark ?? "NA"),
                                                          ),
                                                        ],
                                                      ),
                                              ],
                                            ),
                                          ),
                                        ),

                                        const SizedBox(
                                          height: 20,
                                        ),
                                        etaTravelloadLoader
                                            ? SmallCircularLoader()
                                            : Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        boxShadow: [
                                                          BoxShadow(
                                                              color: Colors.black.withOpacity(0.1),
                                                              blurRadius: 3.0,
                                                              offset: const Offset(0.0, 1.0)),
                                                        ],
                                                        border:
                                                            Border.all(width: 0.3, color: ColorWrapper.onLayerPrimary),
                                                        borderRadius: const BorderRadius.all(
                                                          Radius.circular(8),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(16.0),
                                                        child: etaTravelModel == null
                                                            ? Column(
                                                                children: [
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Text(
                                                                          "ETA for Travel",
                                                                          style: GoogleFonts.lato(
                                                                            textStyle: const TextStyle(
                                                                              fontSize: 17,
                                                                              fontWeight: AppSize.fw600,
                                                                              color: Color(0XFF2D2D2D),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      Expanded(
                                                                        child: getCountcard('Date', "NA"),
                                                                      ),
                                                                      Expanded(
                                                                        child: getCountcard('Time', "NA"),
                                                                      ),
                                                                      Expanded(
                                                                        child: getCountcard('Duration', "NA"),
                                                                      ),
                                                                      // Expanded(
                                                                      //   child: getCountcard(
                                                                      //       'CRA', ''),
                                                                      // ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              )
                                                            : Column(
                                                                children: [
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Text(
                                                                          "ETA for Travel",
                                                                          style: GoogleFonts.lato(
                                                                            textStyle: const TextStyle(
                                                                              fontSize: 17,
                                                                              fontWeight: AppSize.fw600,
                                                                              color: Color(0XFF2D2D2D),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      Expanded(
                                                                        child: getCountcard(
                                                                            'Date',
                                                                            (etaTravelModel!.travelEtaDate.isEmpty ||
                                                                                    etaTravelModel!.travelEtaDate ==
                                                                                        "0")
                                                                                ? "NA"
                                                                                : etaTravelModel?.travelEtaDate ??
                                                                                    "NA"),
                                                                      ),
                                                                      Expanded(
                                                                        child: getCountcard(
                                                                            'Time',
                                                                            (etaTravelModel!.travelEtaTime.isEmpty ||
                                                                                    etaTravelModel!.travelEtaTime ==
                                                                                        "0")
                                                                                ? "NA"
                                                                                : etaTravelModel?.travelEtaTime ??
                                                                                    "NA"),
                                                                      ),
                                                                      Expanded(
                                                                        child: getCountcard(
                                                                            'Duration',
                                                                            (etaTravelModel?.travelDuration
                                                                                            .toString() ==
                                                                                        "0" ||
                                                                                    etaTravelModel?.travelDuration
                                                                                            .toString() ==
                                                                                        "null")
                                                                                ? "NA"
                                                                                : etaTravelModel?.travelDuration
                                                                                        .toString() ??
                                                                                    "NA"),
                                                                      ),
                                                                      // Expanded(
                                                                      //   child: getCountcard(
                                                                      //       'CRA', ''),
                                                                      // ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 20,
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        boxShadow: [
                                                          BoxShadow(
                                                              color: Colors.black.withOpacity(0.1),
                                                              blurRadius: 3.0,
                                                              offset: const Offset(0.0, 1.0)),
                                                        ],
                                                        border:
                                                            Border.all(width: 0.3, color: ColorWrapper.onLayerPrimary),
                                                        borderRadius: const BorderRadius.all(
                                                          Radius.circular(8),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(16.0),
                                                        child: breakDownTicket?.etaDateTime == null ||
                                                                breakDownTicket?.etaDateTime == ""
                                                            ? Column(
                                                                children: [
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Text(
                                                                          "Latest Resolution ETA",
                                                                          style: GoogleFonts.lato(
                                                                            textStyle: const TextStyle(
                                                                              fontSize: 17,
                                                                              letterSpacing: -0.4,
                                                                              fontWeight: AppSize.fw600,
                                                                              color: Color(0XFF2D2D2D),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      // Expanded(
                                                                      //   child: etaTravelModel?.travelEtaDateResolve ==
                                                                      //       null
                                                                      //       ? Column(
                                                                      //     crossAxisAlignment: CrossAxisAlignment.start,
                                                                      //     children: [
                                                                      //       Text(
                                                                      //         "Date",
                                                                      //         style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.greyLightColor, fontSize: 15.px, fontWeight: AppSize.fw400),
                                                                      //       ),
                                                                      //       Text(
                                                                      //         "NA",
                                                                      //         style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.blackColor, fontSize: 17.px, fontWeight: AppSize.fw600),
                                                                      //       )
                                                                      //     ],
                                                                      //   )
                                                                      //       : getCountcard('Date',
                                                                      //       getDateTime(breakDownTicket!.etaDateTime.isEmpty? "NA" : breakDownTicket!.etaDateTime)),
                                                                      // ),
                                                                      // Expanded(
                                                                      //   child: etaTravelModel?.travelEtaDateResolve ==
                                                                      //       null
                                                                      //       ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                                                      //     Text(
                                                                      //       "Time",
                                                                      //       style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.greyLightColor, fontSize: 15.px, fontWeight: AppSize.fw400),
                                                                      //     ),
                                                                      //     Text(
                                                                      //       "NA",
                                                                      //       style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.blackColor, fontSize: 17.px, fontWeight: AppSize.fw600),
                                                                      //     ),
                                                                      //   ])
                                                                      //       : getCountcard('Time', getTime(etaTravelModel?.travelEtaDateResolve ?? "")),
                                                                      // ),
                                                                      Expanded(
                                                                        child: getCountcard('Date', "NA"),
                                                                      ),
                                                                      Expanded(
                                                                        child: getCountcard('Time', "NA"),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ],
                                                              )
                                                            : Column(
                                                                children: [
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      Expanded(
                                                                        child: Text(
                                                                          "Latest Resolution ETA",
                                                                          style: GoogleFonts.lato(
                                                                            textStyle: const TextStyle(
                                                                              fontSize: 17,
                                                                              letterSpacing: -0.4,
                                                                              fontWeight: AppSize.fw600,
                                                                              color: Color(0XFF2D2D2D),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  const SizedBox(
                                                                    height: 12,
                                                                  ),
                                                                  Row(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    children: [
                                                                      // Expanded(
                                                                      //   child: etaTravelModel?.travelEtaDateResolve ==
                                                                      //       null
                                                                      //       ? Column(
                                                                      //     crossAxisAlignment: CrossAxisAlignment.start,
                                                                      //     children: [
                                                                      //       Text(
                                                                      //         "Date",
                                                                      //         style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.greyLightColor, fontSize: 15.px, fontWeight: AppSize.fw400),
                                                                      //       ),
                                                                      //       Text(
                                                                      //         "NA",
                                                                      //         style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.blackColor, fontSize: 17.px, fontWeight: AppSize.fw600),
                                                                      //       )
                                                                      //     ],
                                                                      //   )
                                                                      //       : getCountcard('Date',
                                                                      //       getDateTime(breakDownTicket!.etaDateTime.isEmpty? "NA" : breakDownTicket!.etaDateTime)),
                                                                      // ),
                                                                      // Expanded(
                                                                      //   child: etaTravelModel?.travelEtaDateResolve ==
                                                                      //       null
                                                                      //       ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                                                      //     Text(
                                                                      //       "Time",
                                                                      //       style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.greyLightColor, fontSize: 15.px, fontWeight: AppSize.fw400),
                                                                      //     ),
                                                                      //     Text(
                                                                      //       "NA",
                                                                      //       style: GoogleFonts.lato(letterSpacing: -0.4.px, color: AppColor.blackColor, fontSize: 17.px, fontWeight: AppSize.fw600),
                                                                      //     ),
                                                                      //   ])
                                                                      //       : getCountcard('Time', getTime(etaTravelModel?.travelEtaDateResolve ?? "")),
                                                                      // ),
                                                                      Expanded(
                                                                        child: breakDownTicket!.etaDateTime == null ||
                                                                                latestDate.isEmpty ||
                                                                                latestDate == null
                                                                            ? SmallCircularLoader(
                                                                                // color:AppColor.redColor,
                                                                                )
                                                                            : getCountcard('Date', latestDate),
                                                                      ),
                                                                      Expanded(
                                                                        child: breakDownTicket!.etaDateTime == null ||
                                                                                latestTime.isEmpty ||
                                                                                latestTime == null
                                                                            ? SmallCircularLoader(
                                                                                //color:AppColor.redColor,
                                                                                )
                                                                            : getCountcard('Time', latestTime),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                        const SizedBox(
                                          height: 20,
                                        ),

                                        ///After deployment it will be called
                                        Visibility(
                                          visible: widget.isFromTicketDetails,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              isSubCallTypeLoaded
                                                  ? Expanded(
                                                      flex: 1,
                                                      child: Container(
                                                        padding: EdgeInsets.all(4),
                                                        child: SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child: SmallCircularLoader(),
                                                        ),
                                                        alignment: Alignment.center,
                                                      ),
                                                    )
                                                  : (selectedSubCallType != "" && subCallTypeList.isNotEmpty)
                                                      ? Expanded(
                                                          flex: 1,
                                                          child: Column(
                                                            mainAxisSize: MainAxisSize.min,
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                "Owner",
                                                                style: TextStyleWrapper.textStyle600(fontSize: 15),
                                                              ),
                                                              SizedBox(
                                                                height: 5,
                                                              ),
                                                              IgnorePointer(
                                                                ignoring: isEnableControllers,
                                                                child: DropdownWrapper(
                                                                    width: MediaQuery.of(context).size.width * 0.33,
                                                                    backGroundColor: isEnableControllers
                                                                        ? ColorWrapper.controlBGColor
                                                                        : ColorWrapper.whiteColor,
                                                                    items: subCallTypeList,
                                                                    selectedItem: selectedSubCallType,
                                                                    onChanged: (e) {
                                                                      setState(() {
                                                                        selectedSubCallType = e ?? "";
                                                                        getOwnerListData(selectedSubCallType);
                                                                      });
                                                                    },
                                                                    itemLabelBuilder: (item) => item),
                                                              ),
                                                            ],
                                                          ),
                                                        )
                                                      : const SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child: SmallCircularLoader(),
                                                        ),
                                              const SizedBox(
                                                width: 16,
                                              ),
                                              isOwnerListLoaded
                                                  ? Expanded(
                                                      flex: 1,
                                                      child: Container(
                                                        padding: EdgeInsets.all(4),
                                                        child: const SizedBox(
                                                          height: 20,
                                                          width: 20,
                                                          child: SmallCircularLoader(),
                                                        ),
                                                        alignment: Alignment.center,
                                                      ),
                                                    )
                                                  : Expanded(
                                                      flex: 1,
                                                      child: Column(
                                                        mainAxisSize: MainAxisSize.min,
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            "Sub Call Type",
                                                            style: TextStyleWrapper.textStyle600(fontSize: 15),
                                                          ),
                                                          SizedBox(
                                                            height: 5,
                                                          ),
                                                          IgnorePointer(
                                                            ignoring: isEnableControllers,
                                                            child: DropdownWrapper(
                                                                width: MediaQuery.of(context).size.width * 0.33,
                                                                backGroundColor: isEnableControllers
                                                                    ? ColorWrapper.controlBGColor
                                                                    : ColorWrapper.whiteColor,
                                                                items: ownerList,
                                                                selectedItem: selectedOwner,
                                                                onChanged: (e) {
                                                                  setState(() {
                                                                    selectedOwner = e ?? "";
                                                                    isSubCallTypeEnable =
                                                                        subCallTypeEnableList[ownerList.indexOf(e!)];
                                                                    getCustomerListData(
                                                                        selectedOwner, selectedSubCallType);
                                                                  });
                                                                },
                                                                itemLabelBuilder: (item) => item),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                  flex: 1,
                                                  child: isCustomerListLoaded
                                                      ? Container(
                                                          width: MediaQuery.of(context).size.width * 0.315,
                                                          padding: EdgeInsets.all(4),
                                                          child: const SizedBox(
                                                            height: 20,
                                                            width: 20,
                                                            child: SmallCircularLoader(),
                                                          ),
                                                          alignment: Alignment.center,
                                                        )
                                                      : Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text(
                                                              "Customer Remarks",
                                                              style: TextStyleWrapper.textStyle600(fontSize: 15),
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                            IgnorePointer(
                                                              ignoring: isEnableControllers,
                                                              child: CustomDropdown2(
                                                                  width: MediaQuery.of(context).size.width * 0.325,
                                                                  backGroundColor: isEnableControllers
                                                                      ? ColorWrapper.controlBGColor
                                                                      : ColorWrapper.whiteColor,
                                                                  items: customerList,
                                                                  selectedItem: selectedCustomer,
                                                                  onChanged: (e) {
                                                                    setState(() {
                                                                      selectedCustomer = e ?? "";
                                                                    });
                                                                  },
                                                                  itemLabelBuilder: (item) => item),
                                                            ),
                                                          ],
                                                        ))
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        // isCustomerListLoaded
                                        //     ? Container(
                                        //         width:
                                        //             MediaQuery.of(context)
                                        //                     .size
                                        //                     .width *
                                        //                 0.315,
                                        //         padding:
                                        //             EdgeInsets.all(4),
                                        //         child: const SizedBox(
                                        //           height: 20,
                                        //           width: 20,
                                        //           child:
                                        //               SmallCircularLoader(),
                                        //         ),
                                        //         alignment:
                                        //             Alignment.center,
                                        //       )
                                        //     : Column(
                                        //         mainAxisSize:
                                        //             MainAxisSize.min,
                                        //         crossAxisAlignment:
                                        //             CrossAxisAlignment
                                        //                 .start,
                                        //         children: [
                                        //           Text(
                                        //             "Customer Remarks",
                                        //             style: TextStyleWrapper
                                        //                 .textStyle600(
                                        //                     fontSize: 15),
                                        //           ),
                                        //           const SizedBox(
                                        //             height: 5,
                                        //           ),
                                        //           IgnorePointer(
                                        //             ignoring:
                                        //                 !isSubCallTypeEnable,
                                        //             child: CustomDropdown(
                                        //                 width: MediaQuery.of(
                                        //                             context)
                                        //                         .size
                                        //                         .width *
                                        //                     0.325,
                                        //                 backGroundColor: !isSubCallTypeEnable
                                        //                     ? ColorWrapper
                                        //                         .controlBGColor
                                        //                     : ColorWrapper
                                        //                         .whiteColor,
                                        //                 items:
                                        //                     customerList,
                                        //                 selectedItem:
                                        //                     selectedCustomer,
                                        //                 onChanged: (e) {
                                        //                   setState(() {
                                        //                     selectedCustomer =
                                        //                         e ?? "";
                                        //                   });
                                        //                 },
                                        //                 itemLabelBuilder:
                                        //                     (item) =>
                                        //                         item),
                                        //           ),
                                        //         ],
                                        //       ),
                                        Visibility(
                                          visible: widget.isFromTicketDetails,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                                  Text(
                                                    "Date",
                                                    style: TextStyleWrapper.textStyle600(fontSize: 15),
                                                  ),
                                                  const SizedBox(
                                                    height: 5,
                                                  ),
                                                  IgnorePointer(
                                                    ignoring: isEnableControllers,
                                                    child: Container(
                                                      height: 50,
                                                      color: isEnableControllers
                                                          ? ColorWrapper.controlBGColor
                                                          : Colors.white,
                                                      child: TextField(
                                                        onTap: () async {
                                                          var currentTime = TimeOfDay.now();
                                                          var pickedDate = await showDatePicker(
                                                            context: context,
                                                            initialDate: _selectedDate,
                                                            firstDate: DateTime.now(),
                                                            lastDate: DateTime(2030),
                                                          );

                                                          if (_selectedTimeOfDay != null &&
                                                              _selectedTimeOfDay!.isBefore(currentTime)) {
                                                            Fluttertoast.showToast(
                                                              msg: "Please select a future date and time.",
                                                              toastLength: Toast.LENGTH_LONG,
                                                              gravity: ToastGravity.BOTTOM,
                                                              backgroundColor: Colors.red,
                                                              textColor: Colors.white,
                                                            );
                                                            return;
                                                          }

                                                          if (pickedDate != null) {
                                                            setState(() {
                                                              _selectedDate = pickedDate;
                                                              DateFormat dateFormat = DateFormat("dd/MM/yy");
                                                              selectedNewDate = dateFormat.format(pickedDate);
                                                              print("SelectedDate:${selectedNewDate}");
                                                            });
                                                          }
                                                          // });
                                                        },
                                                        textAlign: TextAlign.start,
                                                        readOnly: true,
                                                        keyboardType: TextInputType.text,
                                                        decoration: InputDecoration(
                                                          hintText: selectedNewDate ?? "Select Date",
                                                          hintStyle: const TextStyle(fontSize: 16),
                                                          border: OutlineInputBorder(
                                                            borderRadius: BorderRadius.circular(8),
                                                            borderSide: const BorderSide(
                                                                width: 1,
                                                                style: BorderStyle.none,
                                                                color: ColorWrapper.controlBorderColor),
                                                          ),
                                                          suffixIcon: const Icon(
                                                            Icons.calendar_month,
                                                            color: AppColor.redColor,
                                                          ),
                                                          contentPadding: const EdgeInsets.only(
                                                            left: 10,
                                                            right: 10,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ]),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                flex: 1,
                                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                                  Text(
                                                    "Resolved By:",
                                                    style: TextStyleWrapper.textStyle600(fontSize: 15),
                                                  ),
                                                  const SizedBox(
                                                    height: 5,
                                                  ),
                                                  IgnorePointer(
                                                    ignoring: isEnableControllers,
                                                    child: Container(
                                                      height: 50,
                                                      color: isEnableControllers
                                                          ? ColorWrapper.controlBGColor
                                                          : Colors.white,
                                                      child: TextField(
                                                        onTap: () async {
                                                          if (selectedNewDate == null) {
                                                            Fluttertoast.showToast(
                                                              msg: "Please select Date first!",
                                                              toastLength: Toast.LENGTH_LONG,
                                                              gravity: ToastGravity.BOTTOM,
                                                              backgroundColor: Colors.red,
                                                              textColor: Colors.white,
                                                            );
                                                            return;
                                                          }

                                                          // Show time picker
                                                          var currentTime = TimeOfDay.now();
                                                          String currentDate =
                                                              DateFormat('dd/MM/yy').format(DateTime.now());
                                                          final pickedTime = await showTimePicker(
                                                            context: context,
                                                            initialTime: currentTime, // Set default time to current
                                                          );

                                                          if (pickedTime != null &&
                                                              selectedNewDate == currentDate &&
                                                              pickedTime.isBefore(currentTime)) {
                                                            Fluttertoast.showToast(
                                                              msg: "Please select a future date and time.",
                                                              toastLength: Toast.LENGTH_LONG,
                                                              gravity: ToastGravity.BOTTOM,
                                                              backgroundColor: Colors.red,
                                                              textColor: Colors.white,
                                                            );
                                                            return;
                                                          }

                                                          if (pickedTime != null) {
                                                            setState(() {
                                                              // Format the selected time with AM/PM
                                                              final now = DateTime.now();
                                                              final selectedTime = DateTime(
                                                                now.year,
                                                                now.month,
                                                                now.day,
                                                                pickedTime.hour,
                                                                pickedTime.minute,
                                                              );
                                                              final timeFormat =
                                                                  DateFormat('HH:mm'); // Formats time in AM/PM
                                                              _selectedTime = timeFormat.format(selectedTime);
                                                              // Store as a string
                                                              _selectedTimeOfDay = pickedTime;
                                                              _apiSelectedTime =
                                                                  DateFormat('hh:mm a').format(selectedTime);
                                                            });
                                                          }
                                                        },
                                                        textAlign: TextAlign.start,
                                                        readOnly: true,
                                                        keyboardType: TextInputType.text,
                                                        decoration: InputDecoration(
                                                          hintText: _apiSelectedTime ?? "Select Time",
                                                          hintStyle: const TextStyle(fontSize: 16),
                                                          border: OutlineInputBorder(
                                                            borderRadius: BorderRadius.circular(8),
                                                            borderSide: const BorderSide(
                                                                width: 1,
                                                                style: BorderStyle.none,
                                                                color: ColorWrapper.controlBorderColor),
                                                          ),
                                                          suffixIcon: const Icon(
                                                            Icons.access_time,
                                                            color: AppColor.redColor,
                                                          ),
                                                          contentPadding: const EdgeInsets.only(
                                                            left: 10,
                                                            right: 10,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ]),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                flex: 1,
                                                child:
                                                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: []),
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        Visibility(
                                          visible: widget.isFromTicketDetails,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                // mainAxisAlignment:
                                                //     MainAxisAlignment
                                                //         .spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        "Attach Document (Optional)",
                                                        style: GoogleFonts.lato(
                                                          textStyle: const TextStyle(
                                                            fontSize: 15,
                                                            fontWeight: AppSize.fw600,
                                                            color: Color(0XFF2D2D2D),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(height: 8.px),
                                                      DottedBorder(
                                                        color: Color(0XFFD9D9D9),
                                                        strokeWidth: 1,
                                                        borderType: BorderType.RRect,
                                                        radius: Radius.circular(8.px),
                                                        // padding: EdgeInsets.only(right:8.px,left:8.px,top:8.px,bottom:8.px),
                                                        child: Container(
                                                          width: 400.px,
                                                          height: 187.px,
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius: BorderRadius.circular(8.0),
                                                          ),
                                                          padding: EdgeInsets.only(
                                                              top: 16.px, bottom: 8.px, right: 24.px, left: 24.px),
                                                          child: Column(
                                                            children: [
                                                              SvgPicture.asset(
                                                                "assets/images/upload.svg",
                                                                color: AppColor.redColor,
                                                              ),
                                                              SizedBox(height: 20.px),
                                                              Text(
                                                                "Choose a file or drag & drop it here",
                                                                style: GoogleFonts.lato(
                                                                  textStyle: TextStyle(
                                                                    fontSize: 17.px,
                                                                    fontWeight: AppSize.fw600,
                                                                    color: Color(0XFF2D2D2D),
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(height: 4.px),
                                                              RichText(
                                                                text: TextSpan(children: [
                                                                  TextSpan(
                                                                    text: "JPEG, PNG, PDF, and MP4 formats ",
                                                                    style: GoogleFonts.lato(
                                                                      textStyle: TextStyle(
                                                                        fontSize: 15.px,
                                                                        fontWeight: AppSize.fw400,
                                                                        letterSpacing: -0.4.px,
                                                                        color: Color(0XFF737373),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: "(Max 20 MB)",
                                                                    style: GoogleFonts.lato(
                                                                      textStyle: TextStyle(
                                                                        fontSize: 12.px,
                                                                        letterSpacing: -0.4.px,
                                                                        fontWeight: AppSize.fw500,
                                                                        color: Color(0XFF737373),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ]),
                                                              ),
                                                              SizedBox(height: 24.px),
                                                              OutlinedButton(
                                                                  onPressed: () {
                                                                    pickFile();
                                                                    setState(() {});
                                                                  },
                                                                  style: OutlinedButton.styleFrom(
                                                                    side: BorderSide(
                                                                      color: AppColor.redColor,
                                                                      width: 1.px,
                                                                    ),
                                                                    shape: RoundedRectangleBorder(
                                                                      borderRadius: BorderRadius.circular(8.0),
                                                                    ),
                                                                    padding: EdgeInsets.symmetric(
                                                                        horizontal: 16.px, vertical: 8.px),
                                                                  ),
                                                                  child: Text("Browse",
                                                                      style: GoogleFonts.lato(
                                                                          fontSize: 16,
                                                                          fontWeight: FontWeight.w600,
                                                                          letterSpacing: -0.4.px,
                                                                          color: AppColor.redColor))),
                                                              SizedBox(height: 16.px),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      if (uploadedFiles.isNotEmpty)
                                                        Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Text(
                                                                "Uploaded Files (${uploadedFiles.length}/5, Total Size: ${totalSize.toStringAsFixed(2)} MB):"),
                                                            SizedBox(height: 10.px),
                                                            SizedBox(
                                                              height: 100.px,
                                                              width: 400.px,
                                                              child: ListView.builder(
                                                                itemCount: uploadedFiles.length,
                                                                itemBuilder: (context, index) {
                                                                  return ListTile(
                                                                    leading: buildFilePreview(uploadedFiles[index]),
                                                                    title: Text(uploadedFiles[index].name,
                                                                        overflow: TextOverflow.ellipsis, maxLines: 1),
                                                                    trailing: IconButton(
                                                                      icon: Icon(Icons.delete),
                                                                      onPressed: () => removeFile(index),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                    ],
                                                  ),
                                                  SizedBox(width: 10.px),
                                                  Expanded(
                                                    flex: 1,
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          "Add Comment",
                                                          style: GoogleFonts.lato(
                                                            textStyle: const TextStyle(
                                                              fontSize: 15,
                                                              fontWeight: AppSize.fw600,
                                                              color: Color(0XFF2D2D2D),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(height: 8.px),
                                                        Container(

                                                            ///width:342.px,
                                                            height: 187.px,
                                                            decoration: BoxDecoration(
                                                              color: Colors.white,
                                                              boxShadow: [
                                                                BoxShadow(
                                                                    color: Color(0XFFD9D9D9).withOpacity(0.1),
                                                                    blurRadius: 3.0,
                                                                    offset: const Offset(0.0, 1.0)),
                                                              ],
                                                              borderRadius: const BorderRadius.all(
                                                                Radius.circular(10),
                                                              ),
                                                            ),
                                                            child: TextField(
                                                              controller: commentController,
                                                              maxLines: 7,
                                                              decoration: InputDecoration(
                                                                border: OutlineInputBorder(
                                                                  borderRadius:
                                                                      BorderRadius.circular(8.0), // Rounded border
                                                                  borderSide: const BorderSide(
                                                                      color: ColorWrapper.greyColor,
                                                                      width: 0.3), // Border color
                                                                ),
                                                                enabledBorder: OutlineInputBorder(
                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                  borderSide: const BorderSide(
                                                                      color: ColorWrapper.greyColor, width: 0.3),
                                                                ),
                                                                focusedBorder: OutlineInputBorder(
                                                                  borderRadius: BorderRadius.circular(8.0),
                                                                  borderSide: const BorderSide(
                                                                      color: ColorWrapper.greyColor,
                                                                      width: 0.3), // Color when focused
                                                                ), // Remove underline when focused
                                                              ),
                                                            )),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                              SizedBox(height: 20.px),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  IgnorePointer(
                                                      ignoring: !isSubCallTypeEnable,
                                                      child: _isLoader == true
                                                          ? SmallCircularLoader(
                                                              // color: AppColor
                                                              //     .redColor,
                                                              )
                                                          : DualButtons(
                                                              positiveButtonText: "Submit For Remark",
                                                              negativeButtonText: "Reset",
                                                              onPressedNegativeButton: () {
                                                                commentController.text = "";
                                                              },
                                                              onPressedPositiveButton: () async {
                                                                setState(() {
                                                                  _isLoader = true;
                                                                });
                                                                if (selectedSubCallType == "Pending for Dispatch") {
                                                                  _pendingForDispatchShowDialog(context);
                                                                  setState(() {
                                                                    _isLoader = false;
                                                                  });
                                                                  return; // Exit the function
                                                                } else if (selectedNewDate == null ||
                                                                    selectedNewDate!.isEmpty) {
                                                                  Fluttertoast.showToast(
                                                                    msg: "Please select a date",
                                                                    toastLength: Toast.LENGTH_SHORT,
                                                                    gravity: ToastGravity.BOTTOM,
                                                                    backgroundColor: Colors.red,
                                                                    textColor: Colors.white,
                                                                  );
                                                                  setState(() {
                                                                    _isLoader = false;
                                                                  });
                                                                  return; // Exit the function
                                                                } else if (_apiSelectedTime == null ||
                                                                    _apiSelectedTime!.isEmpty) {
                                                                  Fluttertoast.showToast(
                                                                    msg: "Please select a time",
                                                                    toastLength: Toast.LENGTH_SHORT,
                                                                    gravity: ToastGravity.BOTTOM,
                                                                    backgroundColor: Colors.red,
                                                                    textColor: Colors.white,
                                                                  );
                                                                  setState(() {
                                                                    _isLoader = false;
                                                                  });
                                                                  return; // Exit the function
                                                                } else if (commentController.text.isEmpty) {
                                                                  Fluttertoast.showToast(msg: "Please Add Comment");
                                                                  _isLoader = false;
                                                                } else if (commentController.text.isNotEmpty) {
                                                                  // String? data =
                                                                  // await SubmitComment
                                                                  //     .submitComment(
                                                                  //     requestBody: {
                                                                  //       "ticketNumber":
                                                                  //       widget
                                                                  //           .ticketNo,
                                                                  //       "atmid":
                                                                  //       widget.atmId,
                                                                  //       "internalRemark":
                                                                  //       commentController
                                                                  //           .text,
                                                                  //       "owner":
                                                                  //       selectedSubCallType,
                                                                  //       "subcallType":
                                                                  //       selectedOwner,
                                                                  //       "customerRemark":
                                                                  //       selectedCustomer,
                                                                  //       "etaDocumentDto": _buildDocumentBody(),
                                                                  //       "createdBy":userName,
                                                                  //       "lastModifiedBy":userName,
                                                                  //       "etaDateTime":"${selectedNewDate} ${_selectedTime}"
                                                                  //     });
                                                                  String? data = await SubmitComment.submitComment(
                                                                    requestBody: _buildRequestBody(),
                                                                  );

                                                                  print("TIMEDATE$_buildRequestBody");
                                                                  if (data != null) {
                                                                    var commentResponseModel = await jsonDecode(data);
                                                                    if (commentResponseModel != null &&
                                                                        commentResponseModel["statusCode"] ==
                                                                            "Success") {
                                                                      _showDialog(context);
                                                                      setState(() {
                                                                        _isLoader = false;
                                                                      });
                                                                    } else {
                                                                      Fluttertoast.showToast(
                                                                          msg: commentResponseModel["message"]);
                                                                      setState(() {
                                                                        _isLoader = false;
                                                                      });
                                                                    }
                                                                  }
                                                                }
                                                              },
                                                            ))
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 20.px),
                                  Column(
                                    children: [
                                      Container(
                                        width: MediaQuery.of(context).size.width * 0.222,
                                        // height: 800,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black.withOpacity(0.1),
                                                blurRadius: 3.0,
                                                offset: const Offset(0.0, 1.0)),
                                          ],
                                          border: Border.all(width: 0.3, color: ColorWrapper.onLayerPrimary),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(8),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 16, bottom: 4, left: 16, right: 10),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "Documents Attached",
                                                    style: GoogleFonts.lato(
                                                      textStyle: const TextStyle(
                                                        fontSize: 16,
                                                        letterSpacing: -0.4,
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
                                              ticketDownloadLoader
                                                  ? SizedBox(
                                                      width: 200,
                                                      height: 100,
                                                      child: Center(child: SmallCircularLoader()),
                                                    )
                                                  : ticketDownloadList.isEmpty
                                                      ? Text("N/A",
                                                          style: GoogleFonts.lato(
                                                              textStyle: const TextStyle(
                                                                  overflow: TextOverflow.ellipsis,
                                                                  color: AppColor.blackColor,
                                                                  fontSize: 15)))
                                                      : Column(
                                                          children: ticketDownloadList.map((item) {
                                                            return Container(
                                                              padding: const EdgeInsets.only(left: 12, right: 5),
                                                              margin: const EdgeInsets.symmetric(vertical: 5),
                                                              decoration: const BoxDecoration(
                                                                  color: Colors.transparent,
                                                                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                                                                  border: Border(
                                                                      right: BorderSide(
                                                                          color: AppColor.greyExtraLightColor,
                                                                          style: BorderStyle.solid,
                                                                          width: 1),
                                                                      left: BorderSide(
                                                                          color: AppColor.greyExtraLightColor,
                                                                          style: BorderStyle.solid,
                                                                          width: 1),
                                                                      bottom: BorderSide(
                                                                          color: AppColor.greyExtraLightColor,
                                                                          style: BorderStyle.solid,
                                                                          width: 1),
                                                                      top: BorderSide(
                                                                          color: AppColor.greyExtraLightColor,
                                                                          style: BorderStyle.solid,
                                                                          width: 1))),
                                                              child: Row(
                                                                mainAxisSize: MainAxisSize.min,
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                children: [
                                                                  SvgPicture.asset('assets/images/image_svg.svg'),
                                                                  const SizedBox(width: 8),
                                                                  const SizedBox(width: 8),
                                                                  Container(
                                                                    width: 150,
                                                                    child: Column(
                                                                      mainAxisSize: MainAxisSize.min,
                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        Text(item.name,
                                                                            style: GoogleFonts.lato(
                                                                                textStyle: const TextStyle(
                                                                                    overflow: TextOverflow.ellipsis,
                                                                                    color: AppColor.blackColor,
                                                                                    fontSize: 15))),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  InkWell(
                                                                    onTap: () {
                                                                      viewDocument(doc: item);
                                                                    },
                                                                    child: const Padding(
                                                                      padding: EdgeInsets.all(8.0),
                                                                      // child: Image(
                                                                      //   image: Svg('assets/images/download.svg'),
                                                                      //   width: 24,
                                                                      //   height: 24,
                                                                      // ),
                                                                      child: Icon(
                                                                        Icons.remove_red_eye_outlined,
                                                                        color: Colors.black,
                                                                        size: 24,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          }).toList(),
                                                        )
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      Container(
                                        width: MediaQuery.of(context).size.width * 0.222,
                                        // height: 800,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.black.withOpacity(0.1),
                                                blurRadius: 3.0,
                                                offset: const Offset(0.0, 1.0)),
                                          ],
                                          border: Border.all(width: 0.3, color: ColorWrapper.onLayerPrimary),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(8),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 4, bottom: 4, left: 10),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                children: [
                                                  Padding(
                                                    padding: const EdgeInsets.only(top: 8, left: 8),
                                                    child: Text(
                                                      "Allocation Details",
                                                      style: GoogleFonts.lato(
                                                        textStyle: const TextStyle(
                                                          fontSize: 17,
                                                          letterSpacing: -0.4,
                                                          fontWeight: AppSize.fw600,
                                                          color: Color(0XFF2D2D2D),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 20,
                                              ),
                                              isTicketAllocationDetailsLoaded
                                                  ? SizedBox(
                                                      width: 200,
                                                      height: 100,
                                                      child: Center(child: SmallCircularLoader()),
                                                    )
                                                  : _ticketAllocationDetailsResponseModel!.data.isEmpty
                                                      ? Center(
                                                          child: Text("N/A",
                                                              style: GoogleFonts.lato(
                                                                  textStyle: const TextStyle(
                                                                      overflow: TextOverflow.ellipsis,
                                                                      letterSpacing: -0.4,
                                                                      color: AppColor.blackColor,
                                                                      fontSize: 15))),
                                                        )
                                                      : Container(
                                                          constraints: BoxConstraints(
                                                              maxHeight: MediaQuery.of(context).size.height * 0.85),
                                                          child: RawScrollbar(
                                                            thumbVisibility: true,
                                                            controller: allocationScrollController,
                                                            thumbColor: Colors.grey[800],
                                                            thickness: 3.0,
                                                            child: SingleChildScrollView(
                                                              controller: allocationScrollController,
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  if (_ticketAllocationDetailsResponseModel
                                                                          ?.data.firstOrNull?.status !=
                                                                      "Ticket Closed")
                                                                    Row(
                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                      children: [
                                                                        Column(
                                                                          children: [
                                                                            Container(
                                                                              height: 20.px,
                                                                              width: 20.px,
                                                                              decoration: BoxDecoration(
                                                                                shape: BoxShape
                                                                                    .circle, // This makes the container circular
                                                                                border: Border.all(
                                                                                  color: AppColor
                                                                                      .greyExtraLightColor, // Border color
                                                                                  width: 2.0, // Border width
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Column(
                                                                              children: List.generate(
                                                                                5,
                                                                                (index) => Container(
                                                                                  width: 1.5, // Dot width
                                                                                  height: 4.0, // Dot height
                                                                                  color: index % 2 == 0
                                                                                      ? AppColor.greyExtraLightColor
                                                                                      : Colors
                                                                                          .transparent, // Alternate colors
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        SizedBox(width: 4.px),
                                                                        Container(
                                                                            width: 238.px,
                                                                            height: 32.px,
                                                                            alignment: Alignment.centerLeft,
                                                                            padding: EdgeInsets.only(
                                                                                left: 8.0.px,
                                                                                right: 8.0.px,
                                                                                bottom: 5.0.px,
                                                                                top: 5.px),
                                                                            decoration: const BoxDecoration(
                                                                              color: Color(0XFFF2F2F2),
                                                                              borderRadius: BorderRadius.all(
                                                                                Radius.circular(6),
                                                                              ),
                                                                            ),
                                                                            child: Text(
                                                                              "Ticket Closed",
                                                                              style: GoogleFonts.lato(
                                                                                  fontSize: 16,
                                                                                  fontWeight: AppSize.fw600,
                                                                                  color:
                                                                                      ColorWrapper.controlBorderColor,
                                                                                  letterSpacing: -0.4.px),
                                                                            ))
                                                                      ],
                                                                    ),
                                                                  SizedBox(
                                                                    height: 8.px,
                                                                  ),
                                                                  Column(
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    mainAxisSize: MainAxisSize.min,
                                                                    children: _ticketAllocationDetailsResponseModel!
                                                                        .data
                                                                        .map((item) {
                                                                      return ticketAllocationDtails(
                                                                          item,
                                                                          _ticketAllocationDetailsResponseModel!.data
                                                                              .indexOf(item));
                                                                    }).toList(),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          );
        });
  }

  viewDocument({required TicketEtaDocumentModel doc}) {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    doc.name,
                    style: GoogleFonts.lato(
                        textStyle:
                            const TextStyle(overflow: TextOverflow.ellipsis, color: AppColor.blackColor, fontSize: 15)),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.close,
                        color: Colors.black,
                        size: 24,
                      )),
                ],
              ),
              content: Wrap(
                children: [
                  SizedBox(
                    width: 500,
                    height: 400,
                    child: Image.memory(base64Decode(doc.document)),
                  )
                ],
              ));
        });
  }

  Widget getTitleCard(String title, String subtitle) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: AppSize.fw400,
                color: Color(0XFF4D4D4D),
              ),
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: AppSize.fw600,
                color: Color(0XFF2D2D2D),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getHeaderText(String title) {
    return Text(
      title,
      style: GoogleFonts.lato(
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: AppSize.fw600,
          color: Color(0XFF2D2D2D),
        ),
      ),
    );
  }

  Widget chartsWidgets() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CurrentUpTimeWidget(
          percentage: 10,
          upTime: "",
          atmCount: 5,
        ),
        const SizedBox(
          width: 20,
        ),
        TicketRaisedsWidget(
          breakDown: 10,
          service: 24,
          updated: 45,
        ),
        const SizedBox(
          width: 20,
        ),
        MachinesWidget(upMachines: 0, downMachines: 0),
        const SizedBox(
          width: 20,
        ),
        Expanded(
          child: Container(),
        )
      ],
    );
  }

  Widget getCustomecard(String icon, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 3.0, offset: const Offset(0.0, 1.0)),
        ],
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 4, left: 10, right: 10),
        child: Row(
          children: [
            SvgPicture.asset('assets/images/$icon.svg'),
            const SizedBox(width: 5),
            Text(
              title,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: AppSize.fw600,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getSubHeaderText(String title, {Color color = AppColor.blackColor, bool isOnTapEnabled = true}) {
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
              fontSize: 20,
              letterSpacing: -0.4,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
    );
  }

  Widget getCountcard(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 15,
              letterSpacing: -0.4,
              fontWeight: AppSize.fw400,
              color: Color(0XFF737373),
            ),
          ),
        ),
        SizedBox(
          height: 6,
        ),
        Tooltip(
          message: "double tap to copy",
          textAlign: TextAlign.right,
          preferBelow: false,
          excludeFromSemantics: false,
          verticalOffset: 10,
          child: InkWell(
            onDoubleTap: () {
              Clipboard.setData(ClipboardData(text: subtitle));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Copied to clipboard')),
              );
            },
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.2),
              child: Text(
                subtitle,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.start,
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    fontSize: 17,
                    letterSpacing: -0.4,
                    fontWeight: AppSize.fw600,
                    color: Color(0XFF2D2D2D),
                  ),
                ),
              ),
            ),
          ),
        ),
        // Text(
        //   subtitle,
        //   style: GoogleFonts.lato(
        //     textStyle: const TextStyle(
        //       fontSize: 17,
        //       fontWeight: AppSize.fw600,
        //       color: Color(0XFF2D2D2D),
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget getCustomeListTile() {
    return Container(
      color: const Color(0XFF23A36D),
      child: Row(
        children: [
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Container(
              color: const Color(0XFFF1FFF9),
              child: Row(
                children: [
                  getListTile('Ticket Number', 'TCKT-758'),
                  getListTile('Owner', 'FLM'),
                  getListTile('Vendor', 'HCMS'),
                  getListTile('Error', ''),
                  getListTile('ETA for Travel', 'Started @ 09:30 AM Duration : 2 hrs '),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0XFFFFEBEE),
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.timelapse_rounded,
                            size: 16,
                          ),
                          Text(
                            '02 HRS',
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(
                                fontSize: 12,
                                fontWeight: AppSize.fw400,
                                color: Color(0XFF2D2D2D),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Container(
                      decoration: const BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.all(
                          Radius.circular(40),
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.red,
                          size: 22,
                        ),
                      ))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getListTile(String title, String subtitle) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: AppSize.fw400,
                  color: Color(0XFF2D2D2D),
                ),
              ),
            ),
            Text(
              subtitle,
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
      ),
    );
  }

  ticketAllocationDetails() async {
    isTicketAllocationDetailsLoaded = true;

    Map<String, String> requestBody = {"atm_id": widget.atmId, "ticket_number": widget.ticketNo};

    _ticketAllocationDetailsResponseModel = await BreakDownTicketData.ticketAllocationDetails(requestBody: requestBody);

    if (_ticketAllocationDetailsResponseModel == null) {
      //Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }
    print("ticket allocation details response ${_ticketAllocationDetailsResponseModel?.toJson()}");
    isTicketAllocationDetailsLoaded = false;

    setState(() {});
  }

  ticketCreationDetails() async {
    try {
      _isTicketCreationDetailsLoaded = true;

      Map<String, String> requestBody = {"ticketno": widget.ticketNo, "atmid": widget.atmId};

      String responseData = await BreakDownTicketData.ticketCreationDetails(requestBody: requestBody);

      if (responseData == null) {
        //Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      print("responseData ticket details ${responseData}");

      _ticketCreationDetailsResponse = ticketCreationDetailsResponseFromJson(responseData);

      print("_ticketCreationDetailsResponse!.toJson() ${_ticketCreationDetailsResponse!.toJson()}");
      _isTicketCreationDetailsLoaded = false;
      setState(() {});
    } catch (e) {
      print("_ticketCreationDetailsResponse!.toJson() ${e.toString()}");
      _isTicketCreationDetailsLoaded = false;
      setState(() {});
    }
  }

  fetchTicketData() async {
    try {
      Map<String, String> requestBody = {"atmid": widget.atmId, "ticketno": widget.ticketNo};
      final breakDownTicketResponse = await BreakDownTicketData.apiCall(requestBody: requestBody);
      if (breakDownTicketResponse == null) {
        //Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      }

      print('breakDownTicketResponse----> $breakDownTicketResponse');
      String userName = await SharedPrefUtils.getString(UserDetails.userName) ?? "test";
      String loginTime = await SharedPrefUtils.getString(UserDetails.userLoginTime) ?? DateTime.now().toString();

      print("logintime$loginTime");
      DateTime parsedDateTime = DateTime.parse(loginTime);
      String formattedDate = DateFormat("dd-MMM-yyyy, hh:mm a").format(parsedDateTime);

      print("formattedDate$formattedDate");

      setState(() {
        // breakDownTicket = jsonDecode(breakDownTicketResponse);
        breakDownTicket = TicketDetailsModel.fromJson(jsonDecode(breakDownTicketResponse));

        if (breakDownTicket?.owner == "Pending for Dispatch") {
          isEnableControllers = true;
        }

        if (breakDownTicket?.etaDateTime == null || (breakDownTicket?.etaDateTime == "")) {
          latestDate = "NA";
          latestTime = "NA";
        } else {
          // First, we need to remove the comma to parse it correctly.
          debugPrint("breakDown date ${breakDownTicket!.etaDateTime}");
          String rawString = breakDownTicket!.etaDateTime ?? "";
          final cleanedString = rawString.trim().replaceAll(RegExp(r'\s+'), ' ');


          // Parse the cleaned string into a DateTime object
          //   DateTime dateTime = DateFormat("dd MMM ''yy, hh:mm a").parse(cleanedString);

          debugPrint("parsed date time      ${cleanedString.codeUnits}");
          final formatter = DateFormat("dd MMM ''yy, hh:mm a");
          final dummyDate = formatter.parse(cleanedString);

          debugPrint("parsed date time 2 ${dummyDate}");
          // Format the DateTime to the required format
          latestDate = DateFormat("dd MMMM ''yy").format(dummyDate);
          latestTime = DateFormat("hh:mm a").format(dummyDate);

          //return "$formattedDate, $formattedTime";
        }

        if (breakDownTicket != null) {
          getSubCallTypeData(breakDownTicket!.subcallType);
        }
        if (breakDownTicket != null) {
          getOwnerListData(breakDownTicket!.owner);
        }
        this.userName = userName;
        this.loginTime = formattedDate;
        isTicketDataFetched = false;
      });
    } catch (e,st) {
      latestDate = "NA";
      latestTime = "NA";
      isTicketDataFetched = false;
      setState(() {});
      print(st);
    }
  }

  getOwnerListData(String owner) async {
    isOwnerListLoaded = true;
    Map<String, String> requestBody = {"category": owner};
    final breakDownTicketResponse = await GetSubCallTypeAndOwner.getOwnerList(requestBody: requestBody);
    if (breakDownTicketResponse == null) {
      //Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    final ownerResponseData = jsonDecode(breakDownTicketResponse);
    print("ownerResponseData ${ownerResponseData}");
    // var listData = ownerResponseData['broadCategoryDtos'];
    ownerList.clear();
    subCallTypeEnableList.clear();
    for (var data in ownerResponseData) {
      if (data != null) {
        ownerList.add(data['name']);
        if (data['updateEnable'] == "false") {
          subCallTypeEnableList.add(false);
        } else {
          subCallTypeEnableList.add(true);
        }
      }
    }
    if (ownerList.isNotEmpty) {
      if (selectedOwner == "" && ownerList.contains(breakDownTicket!.subcallType)) {
        selectedOwner = (breakDownTicket!.subcallType == null || breakDownTicket!.subcallType == "")
            ? ""
            : breakDownTicket!.subcallType;
        isSubCallTypeEnable = (breakDownTicket!.subcallType == null || breakDownTicket!.subcallType == "")
            ? true
            : subCallTypeEnableList[ownerList.indexOf(selectedOwner)];
      } else {
        selectedOwner = ownerList[0];
        isSubCallTypeEnable = subCallTypeEnableList[0];
      }

      getCustomerListData(selectedOwner, selectedSubCallType);
    }
    print("isOwnerListLoaded");
    isOwnerListLoaded = false;
    setState(() {});
  }

  getSubCallTypeData(String subCallType) async {
    isSubCallTypeLoaded = true;
    Map<String, String> requestBody = {"broad-category": subCallType};
    final breakDownTicketResponse = await GetSubCallTypeAndOwner.getSubCallTypeList(requestBody: requestBody);
    if (breakDownTicketResponse == null) {
      //Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    final ownerResponseData = jsonDecode(breakDownTicketResponse);
    subCallTypeList.clear();
    if (ownerResponseData != null) {
      if (ownerResponseData['broadCategoryDtos'] != null) {
        for (var data in ownerResponseData['broadCategoryDtos']) {
          // if(isSubCallTypeEnable = data['category'] == "Pending for Dispatch"){
          //   break;
          // }
          //
          if (data['category'] != null) {
            subCallTypeList.add(data['category']);
          }
        }
      }
    }
    if (subCallTypeList.isNotEmpty) {
      if (selectedSubCallType == "" && subCallTypeList.contains(breakDownTicket!.owner)) {
        selectedSubCallType =
            (breakDownTicket!.owner == "" || breakDownTicket!.owner == null) ? "" : breakDownTicket!.owner;
      } else {
        selectedSubCallType = subCallTypeList[0];
      }
    }

    isSubCallTypeLoaded = false;

    setState(() {});
  }

  getCustomerListData(String subCallType, String ownerType) async {
    isCustomerListLoaded = true;
    Map<String, String> requestBody = {"subcallType": subCallType, "broadCategory": ownerType};
    final breakDownTicketResponse = await GetSubCallTypeAndOwner.getCustomerList(requestBody: requestBody);
    if (breakDownTicketResponse == null) {
      //Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    }

    final ownerResponseData = jsonDecode(breakDownTicketResponse);
    print("customer list data ${ownerResponseData}");
    customerList.clear();
    if (ownerResponseData != null) {
      for (var data in ownerResponseData) {
        if (data['remarks'] != null) {
          customerList.add(data['remarks']);
        }
      }
    }
    if (customerList.isNotEmpty) {
      if (selectedCustomer == "" && customerList.contains(etaTravelModel?.customerRemark)) {
        selectedCustomer = (etaTravelModel?.customerRemark == "" || etaTravelModel?.customerRemark == null)
            ? ""
            : etaTravelModel?.customerRemark ?? "";
      } else {
        selectedCustomer = customerList[0];
      }
    }
    print("selectedCustomer: ${selectedCustomer}");

    isCustomerListLoaded = false;

    setState(() {});
  }

  getTicketETADocuments() async {
    String userName = await SharedPrefUtils.getString(UserDetails.userName) ?? "test";
    Map<String, String> requestBody = {"username": userName, "atmId": widget.atmId, "ticketNumber": widget.ticketNo};
    final getTicketETAUpdateDocumentsJson =
        await BreakDownTicketData.getTicketETAUpdateDocuments(requestBody: requestBody);
    print("LOG!!!!!$getTicketETAUpdateDocumentsJson");
    if (getTicketETAUpdateDocumentsJson == null) {
      //Fluttertoast.showToast(msg: 'Something went wrong');
      return;
    } else {
      setState(() {
        ticketDownloadList = ticketEtaDocumentModelFromJson(getTicketETAUpdateDocumentsJson);
        ticketDownloadLoader = false;
      });
    }
  }

  getTicketETATravelDetails() async {
    try {
      log("ticketNumber12 ${widget.ticketNo}");
      final getTicketETAUpdateDocumentsJson =
          await CesSingleAtmTicketDetails.getEtaTravelDetails(atmId: widget.atmId, ticketNumber: widget.ticketNo);
      log("getTicketETAUpdateDocumentsJson ${getTicketETAUpdateDocumentsJson}");

      if (getTicketETAUpdateDocumentsJson == null || getTicketETAUpdateDocumentsJson == 'null') {
        log("if condition called{}");
        etaTravelloadLoader = false;
        //Fluttertoast.showToast(msg: 'Something went wrong');
        return;
      } else {
        log("else condition called");
        setState(() {
          etaTravelloadLoader = false;
          etaTravelModel = etaTravelModelFromJson(getTicketETAUpdateDocumentsJson);
        });
      }
    } catch (e) {
      if (kDebugMode) {
        print("eta error ${e.toString()}");
      }
    }
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 170,
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/images/success_icon.svg'),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  "Ticket ID - ${widget.ticketNo ?? ""} has\nbeen successfully Submitted.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                GestureDetector(
                  onTap: () {
                    //print("widget.valueData ${widget.valueData}");
                    Navigator.pop(context);
                    Navigator.of(context).pop(widget.valueData);
                    // navState!.pushNamedAndRemoveUntil(
                    //     CMDashboardScreen.route, (route) => false);
                  },
                  child: Container(
                    width: 150,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Okay',
                      style: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _pendingForDispatchShowDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: 170,
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/images/red_exclamation.svg'),
                const SizedBox(
                  height: 16,
                ),
                Text(
                  "Ticket pending to dispatch from Helpdesk team.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  "you can not update ticket",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: AppSize.fw500,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                GestureDetector(
                  onTap: () {
                    //print("widget.valueData ${widget.valueData}");
                    Navigator.pop(context);
                    // navState!.pushNamedAndRemoveUntil(
                    //     CMDashboardScreen.route, (route) => false);
                  },
                  child: Container(
                    width: 150,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Okay',
                      style: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String getDateTime(String? data) {
    if (data == null || data == '') {
      return "";
    }
    // DateTime dateTime = DateTime.parse(data ?? "");
    // String result = DateFormat('dd-MM-yyyy').format(dateTime) ?? "";
    return data.substring(0, 10) ?? "";
  }

  String getTime(String? data) {
    if (data == null || data == '') {
      return "";
    }
    // DateTime dateTime = DateTime.parse(data ?? "");
    // String result = DateFormat('HH-MM').format(dateTime) ?? "";
    return data.substring(10, data.length) ?? "";
  }

  Widget ticketAllocationDtails(tadm.Datum data, int index) {
    print("allocation type :${data.allocationType}");
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            SvgPicture.asset('assets/images/positive_sign.svg'),
            Container(
              width: 2,
              height: _ticketAllocationDetailsResponseModel!.data.isNotEmpty
                  ? _ticketAllocationDetailsResponseModel!.data.length - 1 == index
                      ? null
                      : MediaQuery.of(context).size.height * 0.18
                  //_getColumnHeight()
                  : null,
              color: Color(0XFF23A36D),
            )
          ],
        ),
        SizedBox(
          width: 4,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          // key: _ticketAllocationDetailsResponseModel!.data.isNotEmpty ? _columnKey : null,
          children: [
            Container(
              padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
              decoration: const BoxDecoration(
                color: Color(0XFFF2F2F2),
                borderRadius: BorderRadius.all(
                  Radius.circular(8),
                ),
              ),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ticketAllocationHelperTile(
                        data: data.allocationType,
                        fontWeight: AppSize.fw600,
                        color: ColorWrapper.onLayerPrimary,
                        fontSize: 16),
                    ticketAllocationHelperTile(
                        data: data.createdDate,
                        fontWeight: AppSize.fw400,
                        color: ColorWrapper.greyColorLight,
                        fontSize: 13),
                    ticketAllocationHelperTile(
                        data: data.allocationOwner,
                        fontWeight: AppSize.fw400,
                        color: ColorWrapper.greyColorLight,
                        fontSize: 13),
                    ticketAllocationHelperTile(
                        data: data.subcallType,
                        fontWeight: AppSize.fw400,
                        color: ColorWrapper.greyColorLight,
                        fontSize: 13),
                    ticketAllocationHelperTile(
                        data: data.followUp,
                        fontWeight: AppSize.fw400,
                        color: ColorWrapper.greyColorLight,
                        fontSize: 13),
                    ticketAllocationHelperTile(
                        data: data.status, fontWeight: AppSize.fw400, color: ColorWrapper.greyColorLight, fontSize: 13),
                  ]),
            ),
            SizedBox(
              height: 10,
            )
          ],
        ),
        SizedBox(
          width: 8,
        ),
      ],
    );
  }

  // double _getColumnHeight() {
  //   final RenderBox renderBox = _columnKey.currentContext!.findRenderObject() as RenderBox;
  //   final height = renderBox.size.height;
  //   return height;
  // }

  Widget ticketAllocationHelperTile({
    required var data,
    required FontWeight fontWeight,
    required Color color,
    required double fontSize,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
            visible: data != null && data != "",
            child: const SizedBox(
              height: 5,
            )),
        Container(
          width: MediaQuery.of(context).size.width * 0.176,
          // constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*0.188),
          child: Visibility(
            visible: data != null && data != "",
            child: Text(
              data,
              maxLines: 4,
              style: GoogleFonts.lato(
                  textStyle:
                      TextStyle(fontWeight: fontWeight, color: color, fontSize: fontSize, letterSpacing: -0.4.px)),
            ),
          ),
        ),
      ],
    );
  }

  Widget ticketAllocationCloseTile({
    required var data,
    required FontWeight fontWeight,
    required Color color,
    required double fontSize,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
            visible: data != null && data != "",
            child: const SizedBox(
              height: 5,
            )),
        Container(
          width: MediaQuery.of(context).size.width * 0.176,
          // constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width*0.188),
          child: Visibility(
            visible: data != null && data != "",
            child: Text(
              data,
              maxLines: 4,
              style: GoogleFonts.lato(
                  textStyle:
                      TextStyle(fontWeight: fontWeight, color: color, fontSize: fontSize, letterSpacing: -0.4.px)),
            ),
          ),
        ),
      ],
    );
  }
}
