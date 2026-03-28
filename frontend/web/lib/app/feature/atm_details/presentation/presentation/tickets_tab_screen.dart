import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
// import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details_bloc.dart';
// import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/ticket_details_list_item.dart';

import '../widgets/atm_details_tickets_filter_dialog.dart';

class TicketsTabScreen extends StatelessWidget {
  final String atmId;
  TicketsTabScreen({super.key, required this.atmId});

  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              spacing: 8,
              mainAxisSize: MainAxisSize.min,
              children: [
                BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
                  builder: (context, state) {
                    return FilterButtonWidget(
                      filterCount: state.filterVars.appliedFilterCount,
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (ctx) {
                              return AlertDialog(
                                contentPadding: EdgeInsets.zero,
                                backgroundColor: ColorWrapper.whiteColor,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                content: BlocProvider.value(
                                  value: context.read<AtmDetailsBloc>(),
                                  child: AtmDetailsTicketsFilterDialog(
                                    filterVarsTemp: state.filterVars.copyWith(),
                                    atmId: atmId,
                                  ),
                                ),
                              );
                            });
                      },
                    );
                  },
                ),
                // AutocompleteTextFieldWrapper(
                //     items: ['item 1', 'item 2', 'item 3', 'item 4', 'item 5']
                //         .map((e) => DropdownModel(title: e, value: e))
                //         .toList(),
                //     onChanged: (value) {
                //       controller.text = value.value;
                //     },
                //     controller: controller),

                BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
                  customStatusExtractor: (state) => state.searchStatus,
                  onSuccess: (context, state) {
                    return AutocompleteTextFieldWrapper(
                        inputFormatters: [],
                        items: state.atmTicketSearchList.map((e) {
                          return DropdownModel(title: e.srno, value: e.srno);
                        }).toList(),
                        onChanged: (value) {
                          controller.text = value.value;

                          context.read<AtmDetailsBloc>()
                            ..add(SaveFiltersEvent(state.filterVars.copyWith(searchText: value.value)))
                            ..add(ResetPagination())
                            ..add(GetATMTickets(atmId));
                        },
                        onFieldSubmitted: (value) {
                          controller.text = value;
                          context.read<AtmDetailsBloc>()
                            ..add(SaveFiltersEvent(state.filterVars.copyWith(searchText: value)))
                            ..add(ResetPagination())
                            ..add(GetATMTickets(atmId));
                        },
                        controller: controller);
                  },
                )
              ],
            ),
            BlocSelector<AtmDetailsBloc, AtmDetailsState, int>(
              // buildWhen: (prev, cur) =>
              //     prev.totalTicketCount != cur.totalTicketCount,
              selector: (state) => state.totalTicketCount,
              builder: (context, totalTicketCount) {
                return Text.rich(TextSpan(children: [
                  TextSpan(
                      text: 'Total Number of Tickes : ',
                      style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerTertiary)),
                  TextSpan(
                      text: '${totalTicketCount ?? 0}',
                      style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerInteractive)),
                ]));
              },
            ),
          ],
        ),
        const Gap(8),
        // if (ticketView == TicketView.list)
        // BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
        //   buildWhen: (previous, current) =>
        //       previous.ticketView != current.ticketView,
        //   builder: (context, state) {
        //     if (state.ticketView == TicketView.list) {
        //       return Expanded(
        //           child: ListView.separated(
        //               shrinkWrap: true,
        //               itemBuilder: (context, index) {
        //                 return const TicketDetailsListItem();
        //               },
        //               separatorBuilder: (context, index) => const Gap(8),
        //               itemCount: 20));
        //     } else {
        //       return Expanded(
        //         child: GridView.builder(
        //           shrinkWrap: true,
        //           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //             crossAxisCount: 2,
        //             crossAxisSpacing: 16,
        //             mainAxisSpacing: 8,
        //             childAspectRatio: 632 / 260,
        //           ),
        //           itemCount: 20,
        //           itemBuilder: (context, index) {
        //             return const TicketDetailsGridItem();
        //           },
        //         ),
        //       );
        //     }
        //   },
        // ),

        BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
          buildWhen: (previous, current) =>
              previous.ticketView != current.ticketView ||
              previous.atmTickets != current.atmTickets ||
              previous.ticketsStatus != current.ticketsStatus ||
              previous.hasMoreTickets != current.hasMoreTickets,
          builder: (context, state) {
            final isLoading = state.ticketsStatus == BlocStatus.loading && state.filterVars.pageNumber == 1;
            final isLoadingMore = state.ticketsStatus == BlocStatus.loading && state.filterVars.pageNumber > 1;

            if (isLoading) {
              return Center(
                  child: LoaderWrapper.circularLoader(
                          loaderColor: ColorWrapper.activeBackgroundColor)
                      as Widget);
            }

            final tickets = state.atmTickets;

            Widget loadMoreButton = state.hasMoreTickets
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: LoadMoreButton(
                      onTap: () {
                        context.read<AtmDetailsBloc>().add(GetATMTickets(state.filterVars.atmId ?? ''));
                      },
                      isLoading: isLoadingMore,
                    ),
                  )
                : const SizedBox.shrink();

            if (tickets.isEmpty) {
              return const Center(
                child: Text(
                  'No data found',
                ),
              );
            }

            if (state.ticketView == TicketView.list) {
              return Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    if (index < tickets.length) {
                      return TicketDetailsListItem(ticket: tickets[index]);
                    } else {
                      return loadMoreButton;
                    }
                  },
                  separatorBuilder: (context, index) => const Gap(8),
                  itemCount: tickets.length + (state.hasMoreTickets ? 1 : 0),
                ),
              );
            } else {
              return Expanded(
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 8,
                    childAspectRatio: 632 / 260,
                  ),
                  itemCount: tickets.length + (state.hasMoreTickets ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < tickets.length) {
                      return TicketDetailsGridItem(ticket: tickets[index]);
                    } else {
                      return loadMoreButton;
                    }
                  },
                ),
              );
            }
          },
        ),
        // if (ticketView == TicketView.grid)
        //   Expanded(
        //     child: GridView.builder(
        //       shrinkWrap: true,
        //       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //         crossAxisCount: 2,
        //         crossAxisSpacing: 16,
        //         mainAxisSpacing: 8,
        //         childAspectRatio: 632 / 260,
        //       ),
        //       itemCount: 20,
        //       itemBuilder: (context, index) {
        //         return TicketDetailsGridItem();
        //       },
        //     ),
        //   )
      ],
    );
  }
}
