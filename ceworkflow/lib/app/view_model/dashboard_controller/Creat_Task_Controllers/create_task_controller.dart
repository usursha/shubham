  import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:ceworkflow/app/data/enums/filter_type_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/dashboard_models/create_Task_reasons_list.dart';
import 'package:ceworkflow/app/models/dashboard_models/create_task_atmid_list_response.dart';
import 'package:ceworkflow/app/models/tickets/create_ticket_response_model.dart';
import 'package:ceworkflow/app/repository/create_task_repo/create_task_repo.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:file_picker/file_picker.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class CreateTaskController extends ChangeNotifier {
  final _createTaskRepo = CreateTaskRepo();
  Ref ref;

  CreateTaskController(this.ref);
  //---------- AtmId List Combo-box ------------------------------

  List<CreateTaskAtmidListResponse>? createTaskAtmidListResponse = null;
  List<CreateTaskAtmidListResponse>? filteredItems = [];

  String? selectedAtmid = "";

  //---------- Reasons List Combo-box ------------------------------

  List<CreateTaskReasonsListResponse> createTaskReasonsList = [];
  String? selectedReason = null;

  //---------- Text Editing Controller ----------------------------

  TextEditingController textEditingControllerRequestedBy =
      TextEditingController();
  TextEditingController textEditingControllerComments = TextEditingController();

  //----------- multiple image select --------------------------------

  // List<XFile?> imagesSelected = [];

  List<FileModel> selectedDocs = [];

  int fileMaxSize = 1024;

  CreateTicketResponseModel? createTicketResponseModel;

  bool isLoading = true;


  void getAtmIdList() async {
    try {
      isLoading = true;
      notifyListeners();
      final response = await _createTaskRepo.getAtmIdListData(ref);

      if (response.keys.first == 'true') {

        createTaskAtmidListResponse = createTaskAtmidListResponseFromJson(response.values.first);

        filteredItems = createTaskAtmidListResponse;


        // selectedAtmid = null;
        isLoading = false;
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getAtmIdList catch error $e");
    }
  }

  void getReasonList() async {
    try {
      isLoading = true;
      notifyListeners();
      final response = await _createTaskRepo.getReasonListData(ref);

      if (response.keys.first == 'true') {

        createTaskReasonsList = createTaskReasonsListResponseFromJson(response.values.first);

        //selectedReason = null;
        isLoading = false;
        notifyListeners();
      }

    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getReasonList catch error $e");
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

    await File(newPath).writeAsBytes(modifiedImageBytes);
    return XFile(newPath);
    // return modifiedImageFile;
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

  // Future<XFile?> pickImages() async {
  //   final imagePicker = ImagePicker();
  //   XFile? pickedImage = await imagePicker.pickImage(
  //     source: ImageSource.gallery,
  //   );

  //   if (pickedImage != null) {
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

    // Format the date and time as part of the file name
    // String formattedDateTime = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}_${_twoDigits(now.hour)}-${_twoDigits(now.minute)}-${_twoDigits(now.second)}";

    String latitude = await SharedPrefUtils.getString('latitude') ?? '';
    String longitude = await SharedPrefUtils.getString('longitude') ?? '';

    // Format the date and time as part of the file name
    String formattedDateTime = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}_${_twoDigits(now.hour)}-${_twoDigits(now.minute)}-${_twoDigits(now.second)}-$latitude-$longitude";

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
  // static String getFileSizeString({required int bytes, int decimals = 0}) {
  //   const suffixes = ["b", "kb", "mb", "gb", "tb"];
  //   var i = (log(bytes) / log(1024)).floor();
  //   return ((bytes / pow(1024, i)).toStringAsFixed(decimals)) + suffixes[i];
  // }

  openCamera() async {
    final picker = ImagePicker();
    XFile? pickedImage = await picker.pickImage(source: ImageSource.camera,imageQuality: 50);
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

  // Future<void> openCamera() async {
  //   final picker = ImagePicker();

  //   if (await requestCameraPermission()) {
  //     final XFile? capturedImage = await picker.pickImage(
  //       source: ImageSource.camera,
  //       imageQuality: 50, // Adjust image quality as needed
  //     );
  //     if (capturedImage != null) {
  //       // _imageFileList?.add(capturedImage);

  //     }
  //   }
  // }

  Future<int?> createTicket(
      {required String atmId,
      required String createdBy,
      required String reason,
      required WidgetRef ref,
      required List<FileModel> documentList,
      required String comment}) async {
    
    Map<String, dynamic>? body = await getFileBody(atmId, createdBy, reason, documentList, comment);

    // Map<String, String> body = {
    //   "atmid": atmid,
    //   "createdBy": createdBy,
    //   "reason": reason,
    //   "documentName": documentName,
    //   "document": document,
    //   "comment": comment
    // };
    try {
      final response = await _createTaskRepo.creatTicketRepo(body ?? {}, ref);

      if (response.keys.first == 'true') {

        createTicketResponseModel = createTicketResponseModelFromJson(response.values.first);
        Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();

        if(createTicketResponseModel!.statusCode == "Failed")
        {
          DialogUtils.showCustomDialogCreateTicketFailedApi(NavigationService.navigatorKey
                  .currentContext!, ref, createTicketResponseModel!.message);

        }else{
          reset();
          notifyListeners();

          DialogUtils.showCustomDialogCreatTicketSuccess(NavigationService.navigatorKey.currentContext!, ref, atmId);
        }
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "createTicket catch error $e");
    }
  }

  Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status == PermissionStatus.granted;
  }

  Future<bool> requestStoragePermission() async {
    final status = await Permission.storage.request();
    return status == PermissionStatus.granted;
  }

  Future<void> reset() async {
    selectedAtmid = null;
    selectedReason = null;
    textEditingControllerRequestedBy.text = "";
    textEditingControllerComments.text = "";
    selectedDocs = [];
    notifyListeners();
  }

  Future<Map<String, dynamic>?> getFileBody(String atmId, String createdBy,
      String reason, List<FileModel> documentList, String comment) async {
    if (documentList.length == 0) {

      return await getdeatilsbody(atmId, createdBy, reason, comment);
    } else {
      if (documentList.length == 1) {

        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;

        return await getdeatilsbody(atmId, createdBy, reason, comment, document: document ?? '', documentName: documentName);
      }

      if (documentList.length == 2) {

        String? document = await convertImageToBase64(documentList[0]!.file);
        String documentName = documentList[0]!.file.name;
        
        String? document1 = await convertImageToBase64(documentList[1]!.file);
        String documentName1 = documentList[1]!.file.name;


        return await getdeatilsbody(atmId, createdBy, reason, comment,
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

        return await getdeatilsbody(atmId, createdBy, reason, comment,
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

        return await getdeatilsbody(atmId, createdBy, reason, comment,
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

        return await getdeatilsbody(atmId, createdBy, reason, comment,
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

  getdeatilsbody(String atmid, String createdBy, String reason, String comment,
      {String document = "",
      String documentName = "",
      String document1 = "",
      String document1Name = "",
      String document2 = "",
      String document2Name = "",
      String document3 = "",
      String document3Name = "",
      String document4 = "",
      String document4Name = ""}) {
    return {
      "atmid": atmid,
      "createdBy": createdBy,
      "reason": reason,
      "taskDocumentDto": {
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
      "comment": comment
    };
  }

  List<CreateTaskAtmidListResponse>? searchFilter(value) {
    filteredItems = createTaskAtmidListResponse!
        .where(
            (item) => item.atmId!.toLowerCase().contains(value.toLowerCase()))
        .toList();

    notifyListeners();
  }

  List<CreateTaskAtmidListResponse>? resetSearchFilter() {
    filteredItems = createTaskAtmidListResponse!;
    notifyListeners();
  }
}

Future<String?> convertImageToBase64(XFile image) async {
  final bytes = await File(image.path).readAsBytes();
  return base64Encode(bytes);
}

final createTaskController =
    ChangeNotifierProvider<CreateTaskController>((ref) {
  return CreateTaskController(ref);
});

class FileModel {
  XFile file;
  int fileSize;
  bool isValid;
  FileSizeEnum fileSizeType;
  FileTypeEnum fileTypeEnum;

  FileModel({required this.file, required this.fileSize, required this.isValid, required this.fileSizeType, required this.fileTypeEnum});

}

