import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:ceworkflow/Controllers/telemetry/telemetry_controller.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/customer_care_model/customer_care_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/change_password_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/handler_details_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/manual_tickets_response_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/profile_image_model.dart';
import 'package:ceworkflow/app/models/dashboard_models/profile_privacy_response.dart';
import 'package:ceworkflow/app/repository/customer_care_repo/customer_care_repo.dart';
import 'package:ceworkflow/app/repository/profile_repo/profile_repo.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:filesize/filesize.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class ProfileController extends ChangeNotifier {
  final _homeScreenRepo = ProfileRepo();
  final _customerCareRepo = CustomerCareRepo();

  ProfilePrivacyPolicyResponse? profilePrivacyPolicyResponse = null;
  ChangePasswordResponseModel? changePasswordResponseModel;

  ProfileImageResponse? profileImageResponse = null;
  Ref ref;

  ManualTicketResponseModel? manualTicketResponseModel;

  HandlerDetailsResponse? handlerDetailsResponse = null;

  CustomerCareModel? customerCareModel;

  bool isLoading = false;

  ProfileController(this.ref);

  XFile? imagesSelected = null;

  String? selectedImage = "";
  bool isProfileAPILoad = true;
  String customerCareNumber = "";

  Future<int?> getPrivacyPolicy() async {
    try {
      final response = await _homeScreenRepo.getPrivacyPolicyData(ref);

      if (response.keys.first == 'true') {

        profilePrivacyPolicyResponse =
            profilePrivacyPolicyResponseFromJson(response.values.first);
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: "getPrivacyPolicy catch error $e");
    }
  }

  Future<int?> changePassword(currentPassword, newPassword) async {
    String username = await SharedPrefUtils.getString('username') ?? '';
    Map<String, String> body = {
      "userName": username,
      "currentPassword": currentPassword,
      "newPassword": newPassword,
      "token": '123456',
      "confirmPassword": newPassword
    };


    try {
      final response = await _homeScreenRepo.changePasswordData(body, ref);

      if (response.keys.first == 'true') {
        changePasswordResponseModel = changePasswordResponseModelFromJson(response.values.first);
        if(changePasswordResponseModel!.responseCode == 200)
        {
          ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              content: Text(changePasswordResponseModel!.data!.message ?? ""),
            ),
          );
        }else{
          ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(changePasswordResponseModel!.message ?? ""),
            ),
          );
        }
        isLoading = false;

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ExceptionHandler().exceptionLog(msg: 'changePassword catch error: $e');

      isLoading = false;
      notifyListeners();
    }
  }

  Future<int?> getCustomerCarenum() async{
    try{
      final response = await _customerCareRepo.getCustomerCare();

      if(response.keys.first == 'true' && response.values.first.isNotEmpty) {
        customerCareModel = customerDetailsResponseFromJson(response.values.first[0]);
        customerCareNumber= customerCareModel?.contactNo ?? "";
        notifyListeners();
        return 1;
      }

    }catch(e){
      ExceptionHandler().exceptionLog(msg: "getCustomer catch error $e");
        }
  }

  Future<int?> getProfileImage() async {
    try {
      isProfileAPILoad = true;
      notifyListeners();
      final response = await _homeScreenRepo.getProfileImageData(ref);
      if (response.keys.first == 'true') {

        profileImageResponse = profileImageResponseFromJson(response.values.first);

        if(profileImageResponse!.responseCode == 200)
        {
          selectedImage = profileImageResponse?.data.imageId ?? "";
          // ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          //     .showSnackBar(
          //   SnackBar(
          //     backgroundColor: Colors.green,
          //     content: Text(profileImageResponse!.data.message),
          //   ),
          // );
        // }else{
        //   ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
        //       .showSnackBar(
        //     SnackBar(
        //       backgroundColor: Colors.red,
        //       content: Text("User Image Not Found"),
        //     ),
        //   );
        }

        isProfileAPILoad = false;
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      isProfileAPILoad = false;
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong ,Unable To get Image !!!!'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "getProfileImage catch error $e");
    }
    return 0;
  }

  Future<int?> logoutUser() async {
    try {
      var refreshToken = await SharedPrefUtils.getString("refreshToken");
      Map<String, dynamic> body = {
        "refreshToken": refreshToken
      };
      final response = await _homeScreenRepo.logoutUserData(body,ref);
      if (response.keys.first == 'true') {
        ref.read(telemetryServiceController).stopSendingEvents();
        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong ,Unable To get Image !!!!'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "logoutUser catch error $e");
    }
    return 0;
  }

  Future<int?> getManualTickets() async {
    try {
      final response = await _homeScreenRepo.getManualTicketData(ref);
      if (response.keys.first == 'true') {
        manualTicketResponseModel = manualTicketResponseModelFromJson(response.values.first);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong ,$e'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "getManualTickets catch error $e");
    }
    return 0;
  }

  Future<int?> getHandlerDetails() async {
    try {
      final response = await _homeScreenRepo.getHandlerDetailsData(ref);
      if (response.keys.first == 'true') {

        handlerDetailsResponse =
            handlerDetailsResponseFromJson(response.values.first);

        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content:
              Text('Something went wrong ,Unable To get Handler Details !!!!'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "getHandlerDetails catch error: $e");
    }
    return 0;
  }

  Future<int?> setProfileImage({required String fileName, required String base64}) async {
    Map<String, dynamic> body = {
      "parentId": "123",
      "parentType": "User",
      "mediaType": "image",
      "fileName": fileName,
      "base64String": base64
    };

    try {
      final response = await _homeScreenRepo.setProfileImageData(body, ref);
      if (response.keys.first == 'true') {

        ProfileImageResponse? res = profileImageResponseFromJson(response.values.first);

        // selectedImage = res.image ?? "";
        if(res.responseCode == 200)
        {
          ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.green,
              content: Text("Profile picture updated"),
            ),
          );
        }else{
          ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
              .showSnackBar(
            SnackBar(
              backgroundColor: Colors.red,
              content: Text(res.message),
            ),
          );
        }


        notifyListeners();
        return 1;
      }

      return 0;
    } catch (e) {
      ScaffoldMessenger.of(NavigationService.navigatorKey.currentState!.context)
          .showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong ,Unable To Upload Image !!!!'),
        ),
      );
      ExceptionHandler().exceptionLog(msg: "setProfileImage catch error: $e");
    }
    return 0;
  }

  Future<void> requestPermissions(int val) async {
    final PermissionStatus storageStatus = await Permission.storage.request();
    final PermissionStatus cameraStatus = await Permission.camera.request();
    final PermissionStatus photoStatus = await Permission.photos.request();


    if ((storageStatus.isGranted || photoStatus.isGranted) && val == 1) {
      XFile? temSelected = await pickImages();

      // XFile? timeStampImage = await addTimestampToImage(temSelected!);
      // bool isSIzeInMb = await checkFileSize(temSelected!);

      // imagesSelected = timeStampImage;
      // imagesSelected = temSelected;

      if (temSelected != null) {
        imagesSelected = temSelected;

        checkFileSize(temSelected);

        final bytes = await File(imagesSelected!.path).readAsBytes();
        String base64Image = await base64Encode(bytes);
        selectedImage = base64Image;

        // final bytes = await imagesSelected!.readAsBytes();

        // String base64Image = await base64Encode(bytes);

        setProfileImage(fileName: temSelected.name, base64: base64Image);

        notifyListeners();
      }

      // Permissions granted, proceed with image selection and upload
    } else if (cameraStatus.isGranted && val == 2) {
      XFile? temSelected = await openCamera();

      // XFile? timeStampImage = await addTimestampToImage(temSelected!);
      // bool isSIzeInMb = await checkFileSize(temSelected!);

      // imagesSelected = timeStampImage;

      // imagesSelected = temSelected;
      if (temSelected != null) {
        imagesSelected = temSelected;

        final bytes = await File(imagesSelected!.path).readAsBytes();
        String base64Image = await base64Encode(bytes);
        selectedImage = base64Image;
        notifyListeners();

        // final bytes = await imagesSelected!.readAsBytes();

        // String base64Image = await base64Encode(bytes);

        setProfileImage(fileName: temSelected.name, base64: base64Image);
      }
      // Permissions granted, proceed with image selection and upload
    } else {
      // Handle permission denial cases (optional)
      await Permission.storage.request();
      await Permission.photos.request();
      await Permission.camera.request();
    }

    notifyListeners();
  }

  Future<XFile?> pickImages() async {
    final imagePicker = ImagePicker();
    XFile? pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      bool isSIzeInMb = await checkFileSize(pickedImage!);

      if (isSIzeInMb) {
        return pickedImage;
      } else {
        pickedImage = await convertImage(pickedImage);

        if (pickedImage != null) {
          return pickedImage;
        }
        return null;
      }
    }
    return null;
  }

  Future<XFile?> openCamera() async {
    final picker = ImagePicker();
    XFile? pickedImage = await picker.pickImage(source: ImageSource.camera,imageQuality: 50);
    if (pickedImage != null) {
      bool isSIzeInMb = await checkFileSize(pickedImage!);
      if (isSIzeInMb) {
        return pickedImage;
      } else {
        pickedImage = await convertImage(pickedImage);

        if (pickedImage != null) {
          return pickedImage;
        }
        return null;
      }
    }
    return null;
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

  Future<XFile?> convertImage(XFile pickedImage) async {
    File file = convertToFile(pickedImage);

    final bytes = file.readAsBytesSync().lengthInBytes;
    final fs = filesize(bytes); // filesize method available inside package

    if (fs.contains('GB') || fs.contains('TB')) {

      return null;
    } else {

      XFile compFile = await testCompressAndGetFile(file, pickedImage.path);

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

  Future<XFile> testCompressAndGetFile(File file, String targetPath) async {
    // Get the current date and time
    DateTime now = DateTime.now();

    // Format the date and time as part of the file name
    String formattedDateTime =
        "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}_${_twoDigits(now.hour)}-${_twoDigits(now.minute)}-${_twoDigits(now.second)}";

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
}

final profileController = ChangeNotifierProvider<ProfileController>((ref) {
  return ProfileController(ref);
});
