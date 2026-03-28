import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/bloc/index_of_tickets_list/index_of_tickets_list_bloc.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/widgets/ticket_grid_item_widget.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/widgets/ticket_list_item_widget.dart';

class CloseTicketListWidget extends StatelessWidget {
  final IndexOfTicketsListBloc indexOfTicketsListBloc;
  final bool isGridView;
  const CloseTicketListWidget(
      {super.key,
      required this.indexOfTicketsListBloc,
      required this.isGridView});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IndexOfTicketsListBloc, IndexOfTicketsListState>(
        bloc: indexOfTicketsListBloc,
        builder: (context, state) {
          if (state.status.isLoading || state.status.isInitial) {
            return const SizedBox(
                height: 500, child: Center(child: SmallCircularLoader()));
          }

          if (state.status.isError) {
            return SizedBox(
                height: 100,
                child: Center(
                    child: Text(
                  state.errorMsg,
                  maxLines: 10,
                )));
          }

          if (state.status.isSuccess) {
            return SizedBox(
              // height: 100.h - 290,
              width: 100.w,
              child: state.closeTicketList!.isEmpty
                  ? const NoDataFoundWidget()
                  : SingleChildScrollView(
                      // controller: _innerController,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: state.closeTicketList!.map((item) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.date ?? "",
                                    style: TextStyleWrapper.textStyle600(
                                        fontSize: 16,
                                        color: ColorWrapper.onLayerPrimary),
                                  ),
                                  const Gap(8),
                                  Wrap(
                                    alignment: WrapAlignment.spaceBetween,
                                    children: item.ticketData!.map((ticket) {
                                      return isGridView
                                          ? Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 16, bottom: 8),
                                              child: InkWell(
                                                onTap: () {
                                                  context.router.push(
                                                      TicketDetailsPageRoute(
                                                          atmId: ticket
                                                                  .equipmentId ??
                                                              "",
                                                          ticketNo: ticket
                                                                  .ticketNumber ??
                                                              ""));
                                                },
                                                child: TicketGridItemWidget(
                                                    ticket: ticket),
                                              ),
                                            )
                                          : Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 8),
                                              child: InkWell(
                                                onTap: () {
                                                  context.router.push(
                                                      TicketDetailsPageRoute(
                                                          atmId: ticket
                                                                  .equipmentId ??
                                                              "",
                                                          ticketNo: ticket
                                                                  .ticketNumber ??
                                                              ""));
                                                },
                                                child: TicketListItemWidget(
                                                    ticket: ticket),
                                              ),
                                            );
                                    }).toList(),
                                  )
                                ],
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
            );
          }
          return const NoDataFoundWidget();
        });
  }
}
