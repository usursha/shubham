import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/feature/ticket_details_page/presentation/bloc/ticket_details_page/ticket_details_bloc.dart';

class TicketDetailsGalleryWidget extends StatelessWidget {
  const TicketDetailsGalleryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TicketDetailsBloc, TicketDetailsState>(
      builder: (context, state) {
        if (state.galleryStatus.isLoading || state.galleryStatus.isInitial) {
          return Container(
              width: 100.w,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: SmallCircularLoader()));
        }

        if (state.galleryStatus.isError) {
          return Container(
              width: 100.w,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: state.errorMsg.isEmpty
                  ? const NoDataFoundWidget()
                  : Center(
                      child: Text(
                      state.errorMsg,
                      maxLines: 10,
                    )));
        }

        if (state.galleryStatus.isSuccess) {
          return Wrap(
            spacing: 16,
            alignment: WrapAlignment.spaceEvenly,
            children: state.ticketDetailsGalleryEntity!
                .ticketDetailsGalleryResponseModel.documentList
                .map((document) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8)),
                      ),
                      child: Image.network(
                        document.document,
                        width: 25.w - 8,
                        height: 125,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        document.documentName,
                        maxLines: 2,
                        style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.onLayerPrimary, fontSize: 16),
                      ),
                    )
                  ],
                ),
              );
            }).toList(),
          );
        }
        return const Gap(0);
      },
    );
  }
}
