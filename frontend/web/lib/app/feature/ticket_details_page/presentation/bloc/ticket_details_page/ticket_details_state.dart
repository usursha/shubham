part of 'ticket_details_bloc.dart';

class TicketDetailsState extends StateWrapper {
  final TicketDetailsEntity? ticketDetailsEntity;
  final MtdUptimeEntity? mtdUptimeEntity;
  final TicketDetailsGalleryEntity? ticketDetailsGalleryEntity;
  final TicketDetailsAllocationEntity? ticketDetailsAllocationEntity;
  final TicketDetailsDowntimeEntity? ticketDetailsDowntimeEntity;
  final AtmLocationDetailsEntity? atmLocationDetailsEntity;
  final BroadCategoryEntity? broadCategoryEntity;
  final SubCallTypeEntity? subCallTypeEntity;
  final CustomerRemarkEntity? customerRemarkEntity;
  final CommentETAByCmEntity? commentETAByCmEntity;
  final TicketRemarkHistoryEntity? ticketRemarkHistoryEntity;
  final BlocStatus mtdUptimeStatus;
  final BlocStatus galleryStatus;
  final BlocStatus allocationStatus;
  final BlocStatus downTimeStatus;
  final BlocStatus atmLocationStatus;
  final BlocStatus broadCategoryStatus;
  final BlocStatus subCallTypeStatus;
  final BlocStatus remarkStatus;
  final BlocStatus commentETAStatus;
  final BlocStatus imageStatus;
  final BlocStatus remarkHistoryStatus;
  final int pageNumber;
  final List<Uint8List>? imageBytesList;
  final List<RemarkHistoryRecord>? remarkHistoryList;
  final List<String> imageNames;
  final List<int> imageSizes;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool isLazyLoading;

  TicketDetailsState(
      {super.status = BlocStatus.initial,
      super.errorMsg = '',
      this.mtdUptimeStatus = BlocStatus.initial,
      this.galleryStatus = BlocStatus.initial,
      this.allocationStatus = BlocStatus.initial,
      this.downTimeStatus = BlocStatus.initial,
      this.atmLocationStatus = BlocStatus.initial,
      this.broadCategoryStatus = BlocStatus.initial,
      this.subCallTypeStatus = BlocStatus.initial,
      this.remarkStatus = BlocStatus.initial,
      this.commentETAStatus = BlocStatus.initial,
      this.imageStatus = BlocStatus.initial,
      this.remarkHistoryStatus = BlocStatus.initial,
      this.ticketRemarkHistoryEntity,
      this.ticketDetailsEntity,
      this.ticketDetailsGalleryEntity,
      this.ticketDetailsDowntimeEntity,
      this.atmLocationDetailsEntity,
      this.ticketDetailsAllocationEntity,
      this.broadCategoryEntity,
      this.pageNumber = 0,
      this.subCallTypeEntity,
      this.customerRemarkEntity,
      this.commentETAByCmEntity,
      this.mtdUptimeEntity,
      this.imageBytesList = const [],
      this.remarkHistoryList = const [],
      this.imageNames = const [],
      this.selectedDate,
      this.selectedTime,
      this.isLazyLoading = false,
      this.imageSizes = const []});

  @override
  List<Object?> get props => [
        status,
        pageNumber,
        ticketRemarkHistoryEntity,
        imageStatus,
        remarkHistoryList,
        broadCategoryStatus,
        subCallTypeStatus,
        remarkStatus,
        commentETAStatus,
        errorMsg,
        ticketDetailsEntity,
        downTimeStatus,
        ticketDetailsDowntimeEntity,
        atmLocationDetailsEntity,
        mtdUptimeEntity,
        ticketDetailsAllocationEntity,
        ticketDetailsGalleryEntity,
        broadCategoryEntity,
        subCallTypeEntity,
        customerRemarkEntity,
        commentETAByCmEntity,
        atmLocationStatus,
        imageBytesList,
        imageNames,
        imageSizes,
        selectedDate,
        remarkHistoryStatus,
        selectedTime,
        isLazyLoading
      ];

  TicketDetailsState copyWith(
      {BlocStatus? status,
      BlocStatus? imageStatus,
      BlocStatus? mtdUptimeStatus,
      BlocStatus? broadCategoryStatus,
      BlocStatus? subCallTypeStatus,
      BlocStatus? remarkStatus,
      BlocStatus? remarkHistoryStatus,
      BlocStatus? commentETAStatus,
      BlocStatus? allocationStatus,
      BlocStatus? galleryStatus,
      BlocStatus? downTimeStatus,
      BlocStatus? atmLocationStatus,
      String? errorMsg,
      TicketDetailsEntity? ticketDetailsEntity,
      TicketDetailsDowntimeEntity? ticketDetailsDowntimeEntity,
      AtmLocationDetailsEntity? atmLocationDetailsEntity,
      TicketDetailsAllocationEntity? ticketDetailsAllocationEntity,
      TicketDetailsGalleryEntity? ticketDetailsGalleryEntity,
      BroadCategoryEntity? broadCategoryEntity,
      SubCallTypeEntity? subCallTypeEntity,
      CustomerRemarkEntity? customerRemarkEntity,
      CommentETAByCmEntity? commentETAByCmEntity,
      TicketRemarkHistoryEntity? ticketRemarkHistoryEntity,
      List<Uint8List>? imageBytesList,
      List<RemarkHistoryRecord>? remarkHistoryList,
      List<String>? imageNames,
      List<int>? imageSizes,
      DateTime? selectedDate,
      int? pageNumber,
      bool? isLazyLoading,
      TimeOfDay? selectedTime,
      MtdUptimeEntity? mtdUptimeEntity}) {
    return TicketDetailsState(
      status: status ?? super.status,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      remarkHistoryList: remarkHistoryList ?? this.remarkHistoryList,
      pageNumber: pageNumber ?? this.pageNumber,
      remarkHistoryStatus: remarkHistoryStatus ?? this.remarkHistoryStatus,
      mtdUptimeStatus: mtdUptimeStatus ?? this.mtdUptimeStatus,
      imageStatus: imageStatus ?? this.imageStatus,
      broadCategoryStatus: broadCategoryStatus ?? this.broadCategoryStatus,
      subCallTypeStatus: subCallTypeStatus ?? this.subCallTypeStatus,
      remarkStatus: remarkStatus ?? this.remarkStatus,
      commentETAStatus: commentETAStatus ?? this.commentETAStatus,
      atmLocationStatus: atmLocationStatus ?? this.atmLocationStatus,
      broadCategoryEntity: broadCategoryEntity ?? this.broadCategoryEntity,
      subCallTypeEntity: subCallTypeEntity ?? this.subCallTypeEntity,
      isLazyLoading: isLazyLoading ?? this.isLazyLoading,
      customerRemarkEntity: customerRemarkEntity ?? this.customerRemarkEntity,
      commentETAByCmEntity: commentETAByCmEntity ?? this.commentETAByCmEntity,
      ticketRemarkHistoryEntity:
          ticketRemarkHistoryEntity ?? this.ticketRemarkHistoryEntity,
      allocationStatus: allocationStatus ?? this.allocationStatus,
      galleryStatus: galleryStatus ?? this.galleryStatus,
      downTimeStatus: downTimeStatus ?? this.downTimeStatus,
      imageBytesList: imageBytesList ?? this.imageBytesList,
      imageNames: imageNames ?? this.imageNames,
      imageSizes: imageSizes ?? this.imageSizes,
      ticketDetailsEntity: ticketDetailsEntity ?? this.ticketDetailsEntity,
      ticketDetailsAllocationEntity:
          ticketDetailsAllocationEntity ?? this.ticketDetailsAllocationEntity,
      ticketDetailsGalleryEntity:
          ticketDetailsGalleryEntity ?? this.ticketDetailsGalleryEntity,
      errorMsg: errorMsg ?? '',
      mtdUptimeEntity: mtdUptimeEntity ?? this.mtdUptimeEntity,
      atmLocationDetailsEntity:
          atmLocationDetailsEntity ?? this.atmLocationDetailsEntity,
      ticketDetailsDowntimeEntity:
          ticketDetailsDowntimeEntity ?? this.ticketDetailsDowntimeEntity,
    );
  }
}
