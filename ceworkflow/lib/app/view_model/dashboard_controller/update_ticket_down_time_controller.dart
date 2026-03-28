import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/dashboard_models/UpdateTicketDownCallModel.dart';
import 'package:ceworkflow/app/models/dashboard_models/add_remark_request.dart';
import 'package:ceworkflow/app/models/dashboard_models/atm_history_response.dart';
import 'package:ceworkflow/app/models/dashboard_models/broad_category_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/cash_indent_details_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/knowlariry_call_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/prompte_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/remark_history_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_hpy_matrix_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_remark_customer.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_remark_owner_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_vendor_matrix_model.dart';
import 'package:ceworkflow/app/models/tickets/update_remark_response_model.dart';
import 'package:ceworkflow/app/repository/dashboard_repo/home_screen_repo.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Creat_Task_Controllers/create_task_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:file_picker/file_picker.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image/image.dart' as img;
import 'package:geolocator/geolocator.dart';

class UpdateTicketDownTimeController extends ChangeNotifier {
  final _homeScreenRepo = HomeScreenRepo();

  TextEditingController internalController = TextEditingController();

  String eat = '';
  String selectTime = '';
  DateTime? selectedDate = null;
  TimeOfDay? selectedTime = null;
  bool expandDetails = false;

  UpdateTicketDownCall? updateTicketDownCallResponse = null;
  UpdateTicketDownCall? updateTicketDownCallHistoryResponse = null;

  List<CashIndentDetailsResponse> cashIndentDetailsResponse = [];

  //--------- Remark History ---------------------------------------
  List<RemarkHistoryResponse>? remarkHistoryResponse = null;
  //---------- ATM Ticket History Response ------------------------------

  List<TicketHistoryResponse>? ticketHistory = [];

  //---------- owner List Combo-box ------------------------------

  List<UpdateTicketRemarkOwner>? updateTicketRemarkOwnerList = null;

  BroadCategoryResponseModel? broadCategoryResponseModel;

  String? selectedCategory = null;
  List<BroadCategoryDto> broadCategoryDtos = [];

  String? selectedSubCallType = null;
  bool enableETA = false;
  bool updateEnable = true;
  bool showDetails = false;
  // String? defaultOwner = null;

  //---------- Customer List Combo-box ------------------------------

  List<UpdateTicketRemarkCustomer>? updateTicketRemarkCustomerList = [];

  String? selectedCustomerRemark = null;

  //---------- Hyp Matrix ----------------------------------------

  UpdateTicketHpyMatrix? updateTicketHpyMatrixList = null;

  List<bool> isExpandHPY = [];

  //---------- vendor matrix -------------------------------------

  UpdateTicketVendorMatrix? updateTicketVendorMatrixList = null;

  List<bool> isExpandVendor = [];

//------------ promptr ---------------------------------------

  List<UpdateTicketPrompteResponse> updateTicketPrompteList = [];

  List<bool> isExpandPrompte = [];

  //----------- multiple image select --------------------------------

  List<FileModel> selectedDocs = [];

  int fileMaxSize = 1024;

  Ref ref;

  UpdateTicketDownTimeController(this.ref);

  Future<int?> getUpdateTicketDownTime(String atmId, String ticketno) async {
    Map<String, String> body = {"atmid": '$atmId', "ticketno": '$ticketno'};
    try {
      final response = await _homeScreenRepo.getUpdateTicketDownTimeData(body, ref);
      if (response.keys.first == 'true') {

        updateTicketDownCallResponse = updateTicketDownCallFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketDownTime catch error $e");
    }
  }

  Future<int?> postVendorMatrixKnowlarityCall(
      {required String atmId,
        required String vendor,
        required String vendorName,
        required String ceContactNumber}) async {
    Map<String, String> body = {
      "vendor": vendor,
      "atmId": atmId,
      "vendorName": vendorName,
      "ceContactNumber": ceContactNumber
    };
    try {
      final response =
      await _homeScreenRepo.postVendorMatrixKnowlarityCallData(body, ref);

      if (response.keys.first == 'true') {

        KnowlarityCallResponseModel knowlarityCallResponseModel = knowlarityCallResponseModelFromJson(jsonEncode(response.values.first));
        ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
            .showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(knowlarityCallResponseModel.data.message),
          ),
        );
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong,Please try again later'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "postVendorMatrixKnowlarityCall catch error $e");
    }
  }

  Future<int?> postCommonKnowlarityCall(
      {required String agentContactNumber}) async {
    Map<String, String> body = {
      "agentContactNumber": agentContactNumber
    };
    try {
      final response = await _homeScreenRepo.postCommonKnowlarityCallData(body, ref);
      if (response.keys.first == 'true') {

        KnowlarityCallResponseModel knowlarityCallResponseModel = knowlarityCallResponseModelFromJson(jsonEncode(response.values.first));
        ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
            .showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(knowlarityCallResponseModel.data.message),
          ),
        );
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong,Please try again later'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "postCommonKnowlarityCall catch error $e");
    }
  }

  Future<int?> postHPYMatrixKnowlarityCall(
      {required String atmId,
        required int level,
        required String hpyName,}) async {
    Map<String, String> body = {
      "level": level.toString(),
      "atmId": atmId,
      "hpyName": hpyName,
    };
    try {
      final response =
      await _homeScreenRepo.postHPYMatrixKnowlarityCallData(body, ref);

      if (response.keys.first == 'true') {

        KnowlarityCallResponseModel knowlarityCallResponseModel = knowlarityCallResponseModelFromJson(jsonEncode(response.values.first));
        ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
            .showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(knowlarityCallResponseModel.data.message),
          ),
        );
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong,Please try again later'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "postVendorMatrixKnowlarityCall catch error $e");
    }
  }

  Future<int?> getUpdateTicketCashIndentDetasils(String atmId) async {
    Map<String, String> body = {"atmid": atmId};
    cashIndentDetailsResponse = [];
    try {
      final response =
          await _homeScreenRepo.getUpdateTicketCashIndentDetailsData(body, ref);

      if (response.keys.first == 'true') {

        cashIndentDetailsResponse =
            cashIndentDetailsResponseFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketCashIndentDetasils catch error $e");
    }
  }

  Future<int?> getUpdateTicketDownTimeHistory(
      String atmId, String ticketno) async {
    Map<String, String> body = {"atmid": '$atmId', "ticketno": '$ticketno'};
    try {
      final response =
          await _homeScreenRepo.getUpdateTicketDownTimeData(body, ref);
      if (response.keys.first == 'true') {

        updateTicketDownCallHistoryResponse =
            updateTicketDownCallFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketDownTimeHistory catch error $e");
    }
  }

  Future<int?> getUpdateTicketAtmHistory(String atmid) async {
    Map<String, String> body = {"atmid": atmid, "nticket": '5'};
    try {
      final response =
          await _homeScreenRepo.getUpdateTicketAtmHistoryData(body, ref);

      if (response.keys.first == 'true') {

        ticketHistory = ticketHistoryResponseFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUpdateTicketAtmHistory catch error $e");
    }
  }

  Future<int?> getUTRemarkSubCallType({required String broadCategory, required String subCallType}) async {
    try {

      final body = {
        "category": broadCategory,
        "subcallType": subCallType
      };

      final response = await _homeScreenRepo.getUTRemarkSubCallTypeData(ref,body);
      if (response.keys.first == 'true') {

        updateTicketRemarkOwnerList = updateTicketRemarkOwnerFromJson(response.values.first);
        notifyListeners();
        // if (updateTicketRemarkOwnerList != null) {
        //   if (broadCategory != null || broadCategory != '') {
        //     int index = updateTicketRemarkOwnerList!.indexWhere((o) => o.name!.contains(broadCategory));
        //     if (index == -1) {
        //       selectedSubCallType = null;
        //     } else {
        //       selectedSubCallType = updateTicketRemarkOwnerList![index].name;
        //       notifyListeners();
        //
        //       getUTRemarkCustomer(subCallType: selectedSubCallType!,broadCategory: broadCategory);
        //     }
        //   } else {
        //     selectedSubCallType = null;
        //   }
        // }


    notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTRemarkOwner catch error $e");
    }
  }

  Future<int?> getUTRemarkBroadCategory({required String subCallType, required String ticketNumber, required String atmID}) async {
    try {

      final body = {
        "subcallType":subCallType,
        "ticketNumber":ticketNumber,
        "atmId":atmID
      };
      final response = await _homeScreenRepo.getUTRemarkBoardCategoryData(ref,body);
      if (response.keys.first == 'true') {
        broadCategoryResponseModel = await broadCategoryResponseModelFromJson(jsonEncode(response.values.first));

        if (broadCategoryResponseModel != null) {
          selectedCategory = broadCategoryResponseModel!.selectedCategory.isEmpty || broadCategoryResponseModel!.selectedCategory == null ? null : broadCategoryResponseModel!.selectedCategory;
          broadCategoryDtos = broadCategoryResponseModel!.broadCategoryDtos;

          notifyListeners();


        }

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTRemarkBroadCategory catch error $e");
    }
  }

  Future<int?> getUTRemarkCustomer({required String subCallType, required String broadCategory}) async {
    Map<String, String> body = {
      "subcallType": subCallType,
      "broadCategory": broadCategory,
    };

    try {
      final response = await _homeScreenRepo.getUTRemarkCustomerData(body, ref);

      if (response.keys.first == 'true') {

        updateTicketRemarkCustomerList = updateTicketRemarkCustomerFromJson(response.values.first);
        // selectedCustomerRemark = null;

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTRemarkCustomer catch error $e");
    }
  }

  Future<int?> getUTHpyMatrix(String atmId) async {
    Map<String, String> body = {"atmId": atmId};

    try {
      final response = await _homeScreenRepo.getUTHpyMatrixData(body, ref);

      if (response.keys.first == 'true') {

        updateTicketHpyMatrixList =
            updateTicketHpyMatrixFromJson(response.values.first);

        List<bool> allFalseList =
            List.filled(updateTicketHpyMatrixList!.data!.length, false);

        isExpandHPY.addAll(allFalseList);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTHpyMatrix catch error $e");
    }
  }

  Future<int?> getUTVendorMatrix(String vendor, String atmId) async {
    Map<String, String> body = {"vendor": vendor, "atmId": atmId};
    try {
      final response = await _homeScreenRepo.getUTVendorMatrixData(body, ref);

      if (response.keys.first == 'true') {

        updateTicketVendorMatrixList =
            updateTicketVendorMatrixFromJson(response.values.first);

        List<bool> allFalseList =
            List.filled(updateTicketVendorMatrixList!.data!.length, false);

        isExpandVendor.addAll(allFalseList);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getUTVendorMatrix catch error $e");
    }
  }

  Future<int?> getPrompte(String problem) async {
    updateTicketPrompteList = [];
    isExpandPrompte = [];
    Map<String, String> body = {"subCallType": problem};

    try {
      final response = await _homeScreenRepo.getPrompteData(body, ref);

      if (response.keys.first == 'true') {

        updateTicketPrompteList =
            updateTicketPrompteResponseFromJson(response.values.first);

        List<bool> allFalseList =
            List.filled(updateTicketPrompteList.length, false);

        isExpandPrompte.addAll(allFalseList);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getPrompte catch error $e");
    }
  }

  Future<int?> getRemarkHistory(String atmId, String ticketno) async {
    remarkHistoryResponse = null;
    notifyListeners();

    Map<String, String> body = {"ticketno": ticketno, "atmid": atmId};
    try {
      final response = await _homeScreenRepo.getRemarkHistoryData(body, ref);
      if (response.keys.first == 'true') {

        remarkHistoryResponse = remarkHistoryResponseFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getRemarkHistory catch error $e");
    }
  }

  Future<void> requestPermissions(int val) async {
    final PermissionStatus storageStatus = await Permission.storage.request();
    final PermissionStatus cameraStatus = await Permission.camera.request();
    final PermissionStatus photoStatus = await Permission.photos.request();

    if ((storageStatus.isGranted || photoStatus.isGranted) && val == 3) {
      await pickMultipleDocs(type: FileType.any);
    }else if ((storageStatus.isGranted || photoStatus.isGranted) && val == 1) {
      await pickMultipleImages(type: FileType.image);

    } else if (cameraStatus.isGranted && val == 2) {
      await openCamera();
    } else {
      // Handle permission denial cases (optional)
      await Permission.storage.request();
      await Permission.photos.request();
      await Permission.camera.request();
    }

    notifyListeners();
  }

  Future<String?> convertImageToBase64(XFile image) async {
    final bytes = await File(image.path).readAsBytes();
    return base64Encode(bytes);
  }

  Future<Position?> getCurrentLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong ,Location permission denied !!!!'),
        ),
      );

      return null;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    return position ?? null;
  }

  Future<XFile?> addTimestampToImage(XFile? temSelected) async {
    if (temSelected == null) return null;

    // Get the current date and time
    DateTime now = DateTime.now();

    // get location

    Position? position = await getCurrentLocation();

    String latLong = position != null
        ? "Lat: ${position.latitude}, Long: ${position.longitude}"
        : "";

    // Format the date and time as part of the file name
    String formattedDateTime =
        "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}_${_twoDigits(now.hour)}-${_twoDigits(now.minute)}-${_twoDigits(now.second)}";

    final image = img.decodeImage(await temSelected!.readAsBytes())!;
    final timestamp = "${DateTime.now().toString()}\n$latLong";

    img.drawRect(image, x1: 0, y1: 0, x2: 800, y2: 100, color: img.ColorFloat32.rgb(255,255,255),thickness: 100);
    img.drawString(image, x:10, y:10, timestamp, color: img.ColorFloat32.rgb(255,0,0),font: img.arial48);

    // Convert the modified image to XFile
    final Uint8List modifiedImageBytes =
        Uint8List.fromList(img.encodeJpg(image));

    //new path

    File file = convertToFile(temSelected);
    List<String> fileName = file.path.split('/');
    List<String> name = fileName.last.split('.');
    fileName.last = "image_${formattedDateTime}.${name.last}";
    String newPath = fileName.join('/');

    File nFile = await File(newPath).writeAsBytes(modifiedImageBytes);
    return XFile(nFile.path);
    // return modifiedImageFile;
  }

  pickMultipleImages({required FileType type}) async {
    // Use file_picker for more robust cross-platform multiple image selection
    final List<FileModel> pickedImages = [];
    try {
      final results = await FilePicker.platform.pickFiles(type: type, allowMultiple: true, compressionQuality: 10,allowCompression: true, dialogTitle: "Select Max 5 images",withReadStream: false);
      if (results == null) {
        // User canceled or encountered an error
        return pickedImages;
      }

      int pendingDocs = await getCount(results.files.length);

      for(var file in results.files.take(pendingDocs))
      {
        saveDocuments(file: XFile(file.path!), size: file.size, fileTypeEnum: FileTypeEnum.Image);
      }

    } on PlatformException catch (e) {
      // Handle platform-specific exceptions (e.g., permissions)
      ExceptionHandler().exceptionLog(msg: "pickMultipleImages PlatformException error: ${e.message}");
    } catch (err) {
      // Handle other errors
      ExceptionHandler().exceptionLog(msg: "pickMultipleImages catch error: ${err}");
    }
  }


  saveDocuments({required XFile file, required int size, required FileTypeEnum fileTypeEnum})
  {
    int fileSize = (size / 1024).round();
    FileSizeEnum fileSizeEnum = FileSizeEnum.KB;
    if(fileSize > 1024)
    {
      fileSize = (fileSize / 1024).round();
      fileSizeEnum = FileSizeEnum.MB;
    }

    bool isValid = fileSize <= fileMaxSize;
    selectedDocs.add(FileModel(file: file, fileSize: fileSize, isValid: isValid, fileSizeType: fileSizeEnum,fileTypeEnum: fileTypeEnum));

  }


  pickMultipleDocs({required FileType type}) async {
    // Use file_picker for more robust cross-platform multiple image selection
    try {
      final results = await FilePicker.platform.pickFiles(type: type, allowMultiple: true, compressionQuality: 80,allowCompression: true, dialogTitle: "Select Max 5 images",withReadStream: true);

      int pendingFiles = await getCount(results!.files.length);
      for(var file in results.files.take(pendingFiles ?? 0))
      {
        saveDocuments(file: XFile(file.path!), size: file.size, fileTypeEnum: FileTypeEnum.Doc);
      }

    } on PlatformException catch (e) {
      // Handle platform-specific exceptions (e.g., permissions)
      ExceptionHandler().exceptionLog(msg: "pickMultipleImages PlatformException error: ${e.message}");

    } catch (err) {
      // Handle other errors
      ExceptionHandler().exceptionLog(msg: "pickMultipleImages catch error: ${err}");
    }
  }


  Future<XFile?> compressFile(File file) async {
    final filePath = file.absolute.path;

    // Create output file path
    // eg:- "Volume/VM/abcd_out.jpeg"
    final lastIndex = filePath.lastIndexOf(new RegExp(r'.jp'));
    final splitted = filePath.substring(0, (lastIndex));
    final outPath = "${splitted}_out${filePath.substring(lastIndex)}";
    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path, outPath,
      quality: 5,
    );

    return result;
  }


  Future<int> getCount(int tLength) async {
    if (selectedDocs.length == 0) {
      return 5;
    }
    if (selectedDocs.length > 5) {
      return selectedDocs.length - 5;
    }
    if (selectedDocs.length < 5) {
      return 5 - selectedDocs.length;
    }

    return 5;
  }

  // Future<XFile?> pickImages() async {
  //   final imagePicker = ImagePicker();
  //   XFile? pickedImage = await imagePicker.pickImage(
  //     source: ImageSource.gallery,
  //   );

  //   if (pickedImage != null) {
  //     // String? base64 = await convertImageToBase64(pickedImage!);


  //     pickedImage = await addTimestampToImage(pickedImage);

  //     bool isSIzeInMb = await checkFileSize(pickedImage!);


  //     if (isSIzeInMb) {
  //       return pickedImage;
  //     } else {
  //       pickedImage = await convertImage(pickedImage);

  //       if (pickedImage != null) {
  //         return pickedImage;
  //       }
  //       return null;
  //     }
  //   }
  //   return null;
  // }

  Future<XFile?> convertImage(XFile pickedImage) async {
    File file = convertToFile(pickedImage);

    final bytes = file.readAsBytesSync().lengthInBytes;
    final fs = filesize(bytes); // filesize method available inside package

    if (fs.contains('GB') || fs.contains('TB')) {

      return null;
    } else {

      XFile compFile = await testCompressAndGetFile(file);

      // pickedImage = compFile;

      bool isSIzeInMb = await checkFileSize(compFile);

      if (isSIzeInMb) {
        return compFile;
      } else {
        XFile pickedImagecomp = (await convertImage(pickedImage))!;

        if (pickedImagecomp != null) {
          return pickedImagecomp;
        }

        return null;
      }
    }
  }

  Future<bool> checkFileSize(XFile pickedImage) async {
    File file = convertToFile(pickedImage);

    final bytes = file.readAsBytesSync().lengthInBytes;
    final fs = filesize(bytes); // filesize method available inside package

    if (fs.contains('KB') || fs.contains('MB')) {
      if (fs.contains('MB')) {
        List<String> split = fs.split(' ');

        if (double.parse(split[0]) <= 1) {
          return true;
        }
        return false;
      }
      if (fs.contains('KB')) {
        return true;
      }
      return false;
    }
    return false;
  }

  File convertToFile(XFile xFile) => File(xFile.path);

  Future<XFile> testCompressAndGetFile(File file) async {
    // Get the current date and time
    DateTime now = DateTime.now();


    Position? position = await getCurrentLocation();
    // String latitude = await SharedPrefUtils.getString('latitude') ?? '';
    // String longitude = await SharedPrefUtils.getString('longitude') ?? '';

    // Format the date and time as part of the file name
    String formattedDateTime = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}_${_twoDigits(now.hour)}-${_twoDigits(now.minute)}-${_twoDigits(now.second)}-${position!.latitude}-${position.longitude}";

    List<String> fileName = file.path.split('/');

    List<String> name = fileName.last.split('.');

    fileName.last = "image_${formattedDateTime}.${name.last}";

    String newPath = fileName.join('/');
    var result = await FlutterImageCompress.compressAndGetFile(
      file.absolute.path,
      newPath,
      quality: 88,
      rotate: 0,
    );

    return result!;
  }

  String _twoDigits(int n) {
    if (n >= 10) {
      return "$n";
    }
    return "0$n";
  }

  openCamera() async {
    final picker = ImagePicker();
    XFile? pickedImage = await picker.pickImage(source: ImageSource.camera,imageQuality: 50,);
    if (pickedImage != null) {
      var file = File(pickedImage.path);
      // XFile newFile = await testCompressAndGetFile(file);
      XFile? newFile1 = await addTimestampToImage(pickedImage);
      saveDocuments(file: newFile1!, size: file.lengthSync(), fileTypeEnum: FileTypeEnum.Camera);
    }
  }

  removeImageFromList(String fileName) {

    selectedDocs.removeWhere((image) => image?.file.name == fileName);
    notifyListeners();
  }

  void reset() {
    selectedDocs = [];
    internalController.text = '';
    // selectedOwner = null;
    selectedCustomerRemark = null;
    eat = '';
    selectTime = '';
    selectedDate = null;
    selectedTime = null;
    this.notifyListeners();
  }

  void changeIsExpandHPY(index) {
    if (isExpandHPY[index] == true) {
      isExpandHPY[index!] = !isExpandHPY[index!];
    } else {

      bool isFound = isExpandHPY.contains(true);

      if (isFound) {
        int foundedIndex = isExpandHPY.indexOf(true);
        isExpandHPY[foundedIndex] = !isExpandHPY[foundedIndex];
      }

      isExpandHPY[index!] = !isExpandHPY[index!];
    }

    notifyListeners();
  }

  void changeIsExpandVendor(index) {
    if (isExpandVendor[index] == true) {
      isExpandVendor[index!] = !isExpandVendor[index!];
    } else {

      bool isFound = isExpandVendor.contains(true);

      if (isFound) {
        int foundedIndex = isExpandVendor.indexOf(true);
        isExpandVendor[foundedIndex] = !isExpandVendor[foundedIndex];
      }

      isExpandVendor[index!] = !isExpandVendor[index!];
    }

    notifyListeners();
  }

  void changeIsExpandPrompte(index) {
    if (isExpandPrompte[index] == true) {
      isExpandPrompte[index!] = !isExpandPrompte[index!];
    } else {

      bool isFound = isExpandPrompte.contains(true);

      if (isFound) {
        int foundedIndex = isExpandPrompte.indexOf(true);
        isExpandPrompte[foundedIndex] = !isExpandPrompte[foundedIndex];
      }

      isExpandPrompte[index!] = !isExpandPrompte[index!];
    }

    notifyListeners();
  }

  Future<int?> addRemark(
      String ticketNumber,
      String atmid,
      String owner,
      String subCallType,
      String customerRemark,
      String internalRemark,
      String etaDateTime,
      List<FileModel?> documentList,
      String createdBy,
      WidgetRef refW) async {
    Map<String, dynamic>? body = await getbody(
      ticketNumber,
      atmid,
      owner,
      subCallType,
      customerRemark,
      internalRemark,
      etaDateTime,
      documentList,
      createdBy,
    );
    // Map<String, dynamic> body = {
    //   "ticketNumber": ticketNumber,
    //   "atmid": atmid,
    //   "owner": owner,
    //   "customerRemark": customerRemark,
    //   "internalRemark": internalRemark,
    //   "etaDateTime": etaDateTime,
    //   "createdBy": createdBy
    // };
    try {
      print("Add Remark body $body");
      final response = await _homeScreenRepo.addRemarkRepo(body ?? {}, ref);
      print("Add Remark response $response");
      if (response.keys.first == 'true') {

        UpdateRemarkResponseModel res = updateRemarkResponseModelFromJson(jsonEncode(response.values.first));
        if(res.statusCode == "Success")
        {
          notifyListeners();

          ref.read(homeScreenController).getHomeScreen(refW);
          return 1;
        }else{
          Navigator.of(NavigationService
              .navigatorKey.currentState!.context)
              .pop();

          DialogUtils.showCustomDialogCreateTicketFailedApi(
              NavigationService
                  .navigatorKey.currentContext!,
              refW,
              res!.message);
          return 2;
        }
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "addRemark catch error $e");
    }
  }

  Future<Map<String, dynamic>?> getbody(
    String ticketNumber,
    String atmid,
    String owner,
    String subCallType,
    String customerRemark,
    String internalRemark,
    String etaDateTime,
    List<FileModel?> documentList,
    String createdBy,
  ) async {
    if (documentList.length == 0) {

      return await getdeatilsbody(ticketNumber, atmid, owner, subCallType, customerRemark,
          internalRemark, etaDateTime, createdBy);
    } else {
      if (documentList.length == 1) {

        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;

        return await getdeatilsbody(ticketNumber, atmid, owner,subCallType, customerRemark,
            internalRemark, etaDateTime, createdBy,
            document: document ?? '', documentName: documentName);
      }

      if (documentList.length == 2) {

        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;

        String? document1 = await convertImageToBase64(documentList[1]!.file);
        String documentName1 = documentList[1]!.file.name;

        return await getdeatilsbody(ticketNumber, atmid, owner, subCallType, customerRemark,
            internalRemark, etaDateTime, createdBy,
            document: document ?? '',
            documentName: documentName,
            document1: document1 ?? '',
            document1Name: documentName1);
      }

      if (documentList.length == 3) {
        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;

        String? document1 = await convertImageToBase64(documentList[1]!.file);
        String documentName1 = documentList[1]!.file.name;

        String? document2 = await convertImageToBase64(documentList[2]!.file);
        String documentName2 = documentList[2]!.file.name;

        return await getdeatilsbody(ticketNumber, atmid, owner, subCallType, customerRemark,
            internalRemark, etaDateTime, createdBy,
            document: document ?? '',
            documentName: documentName,
            document1: document1 ?? '',
            document1Name: documentName1,
            document2: document2 ?? '',
            document2Name: documentName2);
      }

      if (documentList.length == 4) {
        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;

        String? document1 = await convertImageToBase64(documentList[1]!.file);
        String documentName1 = documentList[1]!.file.name;

        String? document2 = await convertImageToBase64(documentList[2]!.file);
        String documentName2 = documentList[2]!.file.name;

        String? document3 = await convertImageToBase64(documentList[3]!.file);
        String documentName3 = documentList[3]!.file.name;

        return await getdeatilsbody(ticketNumber, atmid, owner, subCallType, customerRemark,
            internalRemark, etaDateTime, createdBy,
            document: document ?? '',
            documentName: documentName,
            document1: document1 ?? '',
            document1Name: documentName1,
            document2: document2 ?? '',
            document2Name: documentName2,
            document3: document3 ?? '',
            document3Name: documentName3);
      }

      if (documentList.length == 5) {
        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;

        String? document1 = await convertImageToBase64(documentList[1]!.file);
        String documentName1 = documentList[1]!.file.name;

        String? document2 = await convertImageToBase64(documentList[2]!.file);
        String documentName2 = documentList[2]!.file.name;

        String? document3 = await convertImageToBase64(documentList[3]!.file);
        String documentName3 = documentList[3]!.file.name;

        String? document4 = await convertImageToBase64(documentList[4]!.file);
        String documentName4 = documentList[4]!.file.name;

        return await getdeatilsbody(ticketNumber, atmid, owner, subCallType, customerRemark,
            internalRemark, etaDateTime, createdBy,
            document: document ?? '',
            documentName: documentName,
            document1: document1 ?? '',
            document1Name: documentName1,
            document2: document2 ?? '',
            document2Name: documentName2,
            document3: document3 ?? '',
            document3Name: documentName3,
            document4: document4 ?? '',
            document4Name: documentName4);
      }
    }

    return null;
  }

  Map<String, dynamic> getdeatilsbody(
    String ticketNumber,
    String atmid,
    String owner,
    String subCallType,
    String customerRemark,
    String internalRemark,
    String etaDateTime,
    String createdBy, {
    String document = "",
    String documentName = "",
    String document1 = "",
    String document1Name = "",
    String document2 = "",
    String document2Name = "",
    String document3 = "",
    String document3Name = "",
    String document4 = "",
    String document4Name = "",
  }) {
    return {
      "ticketNumber": ticketNumber,
      "atmid": atmid,
      "owner": owner,
      "subcallType": subCallType,
      "customerRemark": customerRemark,
      "internalRemark": internalRemark,
      "etaDateTime": etaDateTime,
      "etaDocumentDto": {
        "document": document,
        "documentName": documentName,
        "document1": document1,
        "document1Name": document1Name,
        "document2": document2,
        "document2Name": document2Name,
        "document3": document3,
        "document3Name": document3Name,
        "document4": document4,
        "document4Name": document4Name
      },
      "createdBy": createdBy,
      "lastModifiedBy": createdBy
    };
  }
}

final updateTicketDownTimeController =
    ChangeNotifierProvider<UpdateTicketDownTimeController>((ref) {
  return UpdateTicketDownTimeController(ref);
});
