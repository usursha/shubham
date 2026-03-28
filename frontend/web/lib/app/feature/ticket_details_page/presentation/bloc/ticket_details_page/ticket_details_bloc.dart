import 'dart:convert';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Utils/Constants/constants.dart' as c;
import 'package:ops360/app/feature/ticket_details_page/data/models/atm_location_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/broad_category_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/comment_eta_by_cm_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/customer_remark_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/sub_call_type_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_allocation_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_downtime_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_gallery_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_details_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_reamrk_history_request_model.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/ticket_reamrk_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/atm_location_details_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/broad_category_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/customer_remark_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/mtd_uptime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/sub_call_type_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_allocation_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_downtime_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_details_gallery_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/ticket_remark_history_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/entities/update_eta_by_cm_entity.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/allocation_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/atm_location_details_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/broad_category_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/comment_eta_by_cm_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/customer_remark_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/gallery_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/mtd_uptime_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/sub_call_type_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/ticket_details_downtime_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/ticket_details_uc.dart';
import 'package:ops360/app/feature/ticket_details_page/domain/use_cases/ticket_remark_history_uc.dart';

part 'ticket_details_event.dart';
part 'ticket_details_state.dart';

class TicketDetailsBloc extends Bloc<TicketDetailsEvent, TicketDetailsState> {
  final TicketDetailsUc ticketDetailsUc;
  final MtdUptimeUc mtdUptimeUc;
  final GalleryUc galleryUc;
  final AllocationUc allocationUc;
  final TicketDetailsDownTimeUc ticketDetailsDownTimeUc;
  final AtmLocationDetailsUc atmLocationDetailsUc;
  final BroadCategoryUc broadCategoryUc;
  final SubCallTypeUc subCallTypeUc;
  final CustomerRemarkUc customerRemarkUc;
  final CommentETAByCmUc commentETAByCmUc;
  final TicketRemarkHistoryUc ticketRemarkHistoryUc;

  TicketDetailsBloc(
      {required this.ticketDetailsUc,
      required this.mtdUptimeUc,
      required this.galleryUc,
      required this.ticketDetailsDownTimeUc,
      required this.atmLocationDetailsUc,
      required this.broadCategoryUc,
      required this.subCallTypeUc,
      required this.customerRemarkUc,
      required this.commentETAByCmUc,
      required this.ticketRemarkHistoryUc,
      required this.allocationUc})
      : super(TicketDetailsState(status: BlocStatus.initial)) {
    on<LoadTicketDetailsEvent>((loadTicketDetailsEvent));
    on<LoadMtdUptimeDataEvent>((loadMtdUptimeDataEvent));
    on<LoadGalleryDataEvent>((loadGalleryDataEvent));
    on<LoadAllocationDataEvent>((loadAllocationDataEvent));
    on<LoadDownTimeDataEvent>((loadDownTimeDataEvent));
    on<LoadBroadCategoryEvent>((loadBroadCategoryEvent));
    on<LoadSubCallTypeEvent>((loadSubCallTypeEvent));
    on<LoadCustomerRemarkEvent>((loadCustomerRemarkEvent));
    on<LoadRemarkHistoryEvent>((loadRemarkHistoryEvent));
    on<AppendRemarkHistoryEvent>((appendRemarkHistoryEvent));
    on<CommentETAByCmEvent>((commentETAByCmEvent));
    on<LoadATMLocationDetailsEvent>((loadATMLocationDetailsEvent));
    on<SelectImageEvent>((selectImageEvent));
    on<CaptureImageEvent>((captureImageEvent));
    on<SelectDateEvent>((selectDateEvent));
    on<SelectTimeEvent>((selectTimeEvent));
    on<ResetDataEvent>((resetDataEvent));
  }

  final ValueNotifier<String?> selectedBroadCategory = ValueNotifier(null);
  final ValueNotifier<String?> selectedSubCallType = ValueNotifier(null);
  final ValueNotifier<String?> selectedRemark = ValueNotifier(null);
  final ValueNotifier<TextEditingController?> remarkController =
      ValueNotifier(TextEditingController());
  final int maxFileSize = 1 * 1024 * 1024; // 2 MB limit

  void resetDataEvent(
    ResetDataEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      selectedBroadCategory.value = null;
      selectedSubCallType.value = null;
      selectedRemark.value = null;
      remarkController.value!.text = "";
      state.selectedTime = null;
      state.selectedDate = null;
      emit.call(state.copyWith(
          selectedDate: null,
          selectedTime: null,
          imageSizes: [],
          imageNames: [],
          imageBytesList: [],
          imageStatus: BlocStatus.initial));
    } catch (e) {
      state.copyWith(
          imageStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void selectDateEvent(
    SelectDateEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(selectedDate: event.date));
    } catch (e) {
      state.copyWith(
          imageStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  bool isToday(DateTime selectedDate) {
    final now = DateTime.now();
    return selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;
  }

  bool isFutureTime(TimeOfDay selectedTime) {
    final now = DateTime.now();

    // Convert TimeOfDay to DateTime for today
    final selectedDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    return selectedDateTime.isAfter(now);
  }

  void selectTimeEvent(
    SelectTimeEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      if (isToday(state.selectedDate!)) {
        if (isFutureTime(event.time)) {
          emit.call(state.copyWith(selectedTime: event.time));
        } else {
          ToastMessage.toastMessage(
              context: event.context,
              toastWrapperType: ToastWrapperType.success,
              title: "Failed",
              subTitle: "Please select valid time",
              action: () {
                Navigator.pop(event.context);
              });
        }
      } else {
        emit.call(state.copyWith(selectedTime: event.time));
      }
    } catch (e) {
      state.copyWith(
          imageStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void selectImageEvent(
    SelectImageEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(imageStatus: BlocStatus.loading));
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowCompression: true,
        allowedExtensions: ['png', 'jpg', 'jpeg'],
        allowMultiple: true, // ✅ multiple selection
      );
      List<Uint8List> tempBytes = [];
      List<String> tempNames = [];
      List<int> tempSizes = [];
      if (result != null) {
        final limitedFiles = result.files.take(5).toList();
        for (var file in limitedFiles) {
          if (file.size > maxFileSize) {
            ToastMessage.toastMessage(
                context: event.context,
                toastWrapperType: ToastWrapperType.success,
                title: "Failed",
                subTitle: "${file.name} is larger than 1 MB. Compressing...",
                action: () {
                  Navigator.pop(event.context);
                });
          }

          if (file.size > maxFileSize) {
            final original = img.decodeImage(file.bytes!);
            if (original == null) continue;

            // ✅ Compress by re-encoding to JPEG at 70% quality
            final compressed = img.encodeJpg(original, quality: 70);

            tempBytes.add(Uint8List.fromList(compressed));
            tempSizes.add(compressed.length);
          } else {
            tempBytes.add(file.bytes!);
            tempSizes.add(file.size);
          }
          // ✅ Decode image
          tempNames.add(file.name);
        }
      }
      emit.call(state.copyWith(
          imageStatus: BlocStatus.success,
          imageBytesList: tempBytes,
          imageNames: tempNames,
          imageSizes: tempSizes));
    } catch (e) {
      state.copyWith(
          imageStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void captureImageEvent(
    CaptureImageEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      print("Capture Image Event Call");
      emit.call(state.copyWith(imageStatus: BlocStatus.loading));
      final ImagePicker picker = ImagePicker();
      final XFile? file =
          await picker.pickImage(source: ImageSource.camera); // or .gallery

      Uint8List? tempBytes;
      String tempNames = "";
      int tempSizes = 0;
      print("Capture Image ${file!.path}");
      if (state.imageBytesList!.length < 5) {
        Uint8List bytes = await file.readAsBytes();
        if (bytes.lengthInBytes > maxFileSize) {
          ToastMessage.toastMessage(
              context: event.context,
              toastWrapperType: ToastWrapperType.success,
              title: "Failed",
              subTitle: "${file.name} is larger than 1 MB. Compressing...",
              action: () {
                Navigator.pop(event.context);
              });
        }

        if (bytes.lengthInBytes > maxFileSize) {
          final original = img.decodeImage(bytes);

          // ✅ Compress by re-encoding to JPEG at 70% quality
          final compressed = img.encodeJpg(original!, quality: 70);
          print("compressed $compressed");
          tempBytes = Uint8List.fromList(compressed);
          tempSizes = compressed.length;
        } else {
          tempBytes = bytes;
          tempSizes = bytes.lengthInBytes;
        }
        // ✅ Decode image
        tempNames = file.name;
        List<Uint8List> byteList = state.imageBytesList ?? [];
        List<String> namesList = state.imageNames ?? [];
        List<int> sizeList = state.imageSizes ?? [];
        byteList.add(tempBytes!);
        namesList.add(tempNames);
        sizeList.add(tempSizes);
        print("Capture Images ${byteList.length}");
        emit.call(state.copyWith(
            imageStatus: BlocStatus.success,
            imageBytesList: byteList,
            imageNames: namesList,
            imageSizes: sizeList));
      } else {
        ToastMessage.toastMessage(
            context: event.context,
            toastWrapperType: ToastWrapperType.danger,
            title: "Failed",
            subTitle: "You can Capture or Select only 5 images",
            action: () {
              Navigator.pop(event.context);
            });
      }
    } catch (e) {
      print("Image Capture Error $e");
      state.copyWith(
          imageStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadTicketDetailsEvent(
    LoadTicketDetailsEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response = await ticketDetailsUc.call(
          params: UseCaseRequestModel(
              body: ticketDetailsRequestModelToJson(TicketDetailsRequestModel(
                  atmid: event.atmId, ticketno: event.ticketNo))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            status: BlocStatus.success,
            ticketDetailsEntity: res,
          ));
          if (event.loadBroadCategory) {
            add(LoadBroadCategoryEvent(
                subCallType: res.ticketDetailsResponseModel.subcalltype));
          }
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadMtdUptimeDataEvent(
    LoadMtdUptimeDataEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(mtdUptimeStatus: BlocStatus.loading));

      var response = await mtdUptimeUc.call(
          params: UseCaseRequestModel(body: event.atmId));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            mtdUptimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            mtdUptimeStatus: BlocStatus.success,
            mtdUptimeEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          mtdUptimeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadGalleryDataEvent(
    LoadGalleryDataEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(galleryStatus: BlocStatus.loading));

      var response = await galleryUc.call(
          params: UseCaseRequestModel(
              body: ticketDetailsGalleryRequestModelToJson(
                  TicketDetailsGalleryRequestModel(
        ticketNumber: event.ticketNo, //"2025-8-OPS-01000023"
      ))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            galleryStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            galleryStatus: BlocStatus.success,
            ticketDetailsGalleryEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          galleryStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadAllocationDataEvent(
    LoadAllocationDataEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(allocationStatus: BlocStatus.loading));

      var response = await allocationUc.call(
          params: UseCaseRequestModel(
              body: ticketDetailsAllocationRequestModelToJson(
                  TicketDetailsAllocationRequestModel(
                      atmId: event.atmId, ticketNumber: event.ticketNo))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            allocationStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            allocationStatus: BlocStatus.success,
            ticketDetailsAllocationEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          allocationStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadDownTimeDataEvent(
    LoadDownTimeDataEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(downTimeStatus: BlocStatus.loading));

      var response = await ticketDetailsDownTimeUc.call(
          params: UseCaseRequestModel(
              body: ticketDetailsDownTimeRequestModelToJson(
                  TicketDetailsDownTimeRequestModel(
                      atmId: event.atmId, ticketNumber: event.ticketNo))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            downTimeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            downTimeStatus: BlocStatus.success,
            ticketDetailsDowntimeEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          downTimeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadATMLocationDetailsEvent(
    LoadATMLocationDetailsEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(atmLocationStatus: BlocStatus.loading));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";
      var response = await atmLocationDetailsUc.call(
          params: UseCaseRequestModel(
              body: atmLocationRequestModelToJson(AtmLocationRequestModel(
                  userName: userName,
                  atmId: event.atmNo,
                  ticketNumber: event.ticketNo))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            atmLocationStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            atmLocationStatus: BlocStatus.success,
            atmLocationDetailsEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          atmLocationStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadBroadCategoryEvent(
    LoadBroadCategoryEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(broadCategoryStatus: BlocStatus.loading));

      var response = await broadCategoryUc.call(
          params: UseCaseRequestModel(
              body: broadCategoryRequestModelToJson(BroadCategoryRequestModel(
                  broadCategory: event.subCallType))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            broadCategoryStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            broadCategoryStatus: BlocStatus.success,
            broadCategoryEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          broadCategoryStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadSubCallTypeEvent(
    LoadSubCallTypeEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(subCallTypeStatus: BlocStatus.loading));
      selectedSubCallType.value = null;
      var response = await subCallTypeUc.call(
          params: UseCaseRequestModel(
              body: subCallTypeRequestModelToJson(SubCallTypeRequestModel(
                  category: selectedBroadCategory.value ?? ""))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            subCallTypeStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            subCallTypeStatus: BlocStatus.success,
            subCallTypeEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          subCallTypeStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadCustomerRemarkEvent(
    LoadCustomerRemarkEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(remarkStatus: BlocStatus.loading));
      selectedRemark.value = null;
      var response = await customerRemarkUc.call(
          params: UseCaseRequestModel(
              body: customerRemarkRequestModelToJson(CustomerRemarkRequestModel(
                  subcallType: selectedSubCallType.value ?? "",
                  broadCategory: selectedBroadCategory.value ?? ""))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            remarkStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            remarkStatus: BlocStatus.success,
            customerRemarkEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          remarkStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void loadRemarkHistoryEvent(
    LoadRemarkHistoryEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(remarkHistoryStatus: BlocStatus.loading));
      int pageNumber = state.pageNumber + 1;
      var response = await ticketRemarkHistoryUc.call(
          params: UseCaseRequestModel(
              body: ticketRemarkHistoryRequestModelToJson(
                  TicketRemarkHistoryRequestModel(
                      atmid: "APCN16320", //event.atmNo,
                      ticketno: "2024-11-API-01873052-S2", //event.ticketNo,
                      pageNumber: pageNumber,
                      pageSize: 10))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            remarkHistoryStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            remarkHistoryStatus: BlocStatus.success,
            ticketRemarkHistoryEntity: res,
            pageNumber: pageNumber,
            remarkHistoryList: res.ticketRemarkHistoryResponseModel.record,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          remarkHistoryStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }

  void appendRemarkHistoryEvent(
    AppendRemarkHistoryEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(isLazyLoading: true));
      int pageNumber = state.pageNumber + 1;
      var response = await ticketRemarkHistoryUc.call(
          params: UseCaseRequestModel(
              body: ticketRemarkHistoryRequestModelToJson(
                  TicketRemarkHistoryRequestModel(
                      atmid: "APCN16320", //event.atmNo,
                      ticketno: "2024-11-API-01873052-S2", //event.ticketNo,
                      pageNumber: pageNumber,
                      pageSize: 10))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            remarkHistoryStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          List<RemarkHistoryRecord> records =
              List.of(state.remarkHistoryList ?? [])
                ..addAll(res.ticketRemarkHistoryResponseModel.record ?? []);
          Map<String, List<RemarkHistoryData>> groupedByRank = {};
          for (var group in records) {
            if (!groupedByRank.containsKey(group.date)) {
              groupedByRank[group.date ?? ""] = [];
            }
            groupedByRank[group.date]!.addAll(group.data ?? []);
          }
          List<RemarkHistoryRecord> groupedList =
              groupedByRank.entries.map((entry) {
            return RemarkHistoryRecord(
                date: entry.key, data: entry.value, id: null);
          }).toList();
          emit.call(state.copyWith(
              isLazyLoading: false,
              ticketRemarkHistoryEntity: res,
              pageNumber: pageNumber,
              remarkHistoryList: groupedList));
        },
      );
    } catch (e) {
      state.copyWith(isLazyLoading: false, errorMsg: 'Try Again Later');
    }
  }

  void commentETAByCmEvent(
    CommentETAByCmEvent event,
    Emitter<TicketDetailsState> emit,
  ) async {
    try {
      emit.call(state.copyWith(commentETAStatus: BlocStatus.loading));
      String userName =
          (await SharedPrefUtils.getString(c.UserDetails.userName)) ?? "";
      String doc = "";
      String docName = "";
      String doc1 = "";
      String docName1 = "";
      String doc2 = "";
      String docName2 = "";
      String doc3 = "";
      String docName3 = "";
      String doc4 = "";
      String docName4 = "";
      if (state.imageNames.length == 1) {
        doc = base64Encode(state.imageBytesList![0]);
        docName = state.imageNames[0];
      } else if (state.imageNames.length == 2) {
        doc = base64Encode(state.imageBytesList![0]);
        docName = state.imageNames[0];
        doc1 = base64Encode(state.imageBytesList![1]);
        docName1 = state.imageNames[1];
      } else if (state.imageNames.length == 3) {
        doc = base64Encode(state.imageBytesList![0]);
        docName = state.imageNames[0];
        doc1 = base64Encode(state.imageBytesList![1]);
        docName1 = state.imageNames[1];
        doc2 = base64Encode(state.imageBytesList![2]);
        docName2 = state.imageNames[2];
      } else if (state.imageNames.length == 4) {
        doc = base64Encode(state.imageBytesList![0]);
        docName = state.imageNames[0];
        doc1 = base64Encode(state.imageBytesList![1]);
        docName1 = state.imageNames[1];
        doc2 = base64Encode(state.imageBytesList![2]);
        docName2 = state.imageNames[2];
        doc3 = base64Encode(state.imageBytesList![3]);
        docName3 = state.imageNames[3];
      } else if (state.imageNames.length == 5) {
        doc = base64Encode(state.imageBytesList![0]);
        docName = state.imageNames[0];
        doc1 = base64Encode(state.imageBytesList![1]);
        docName1 = state.imageNames[1];
        doc2 = base64Encode(state.imageBytesList![2]);
        docName2 = state.imageNames[2];
        doc3 = base64Encode(state.imageBytesList![3]);
        docName3 = state.imageNames[3];
        doc4 = base64Encode(state.imageBytesList![4]);
        docName4 = state.imageNames[4];
      }
      String etaDateTime = "";
      if (state.selectedDate != null && state.selectedTime != null) {
        etaDateTime = DateFormat('dd/MM/yy HH:mm').format(DateTime(
          state.selectedDate!.year,
          state.selectedDate!.month,
          state.selectedDate!.day,
          state.selectedTime!.hour,
          state.selectedTime!.minute,
        ));
      }
      var response = await commentETAByCmUc.call(
          params: UseCaseRequestModel(
              body: commentEtaByCmRequestModelToJson(CommentEtaByCmRequestModel(
                  ticketNumber: event.ticketNo,
                  atmid: event.atmNo,
                  internalRemark: remarkController.value == null
                      ? ""
                      : remarkController.value!.text ?? "",
                  owner: selectedBroadCategory.value ?? "",
                  subcallType: selectedSubCallType.value ?? "",
                  customerRemark: selectedRemark.value ?? "",
                  createdBy: userName,
                  lastModifiedBy: userName,
                  etaDateTime: etaDateTime ?? "",
                  etaDocumentDto: EtaDocumentDto(
                      document: doc,
                      documentName: docName,
                      document1: doc1,
                      document1Name: docName1,
                      document2: doc2,
                      document2Name: docName2,
                      document3: doc3,
                      document3Name: docName3,
                      document4: doc4,
                      document4Name: docName4)))));

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            commentETAStatus: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            commentETAStatus: BlocStatus.success,
            commentETAByCmEntity: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(
          commentETAStatus: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
