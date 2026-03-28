import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/coming_soon_dialog.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/Common_Widgets/grid_list_widget.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/bloc/index_of_tickets_list/index_of_tickets_list_bloc.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/widgets/close_ticket_list_widget.dart';
import 'package:ops360/app/feature/index_of_tickets/presentation/widgets/open_ticket_list_widget.dart';

@RoutePage(name: "IndexOfTicketsRoute")
class IndexOfTicketsPage extends StatefulWidget {
  const IndexOfTicketsPage({super.key});

  @override
  State<IndexOfTicketsPage> createState() => _IndexOfTicketsPageState();
}

class _IndexOfTicketsPageState extends State<IndexOfTicketsPage> {
  late IndexOfTicketsListBloc indexOfTicketsListBloc;
  int selectedTab = 0;
  bool isGridView = false;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    indexOfTicketsListBloc = IndexOfTicketsListBloc(
        indexOfTicketsListUc: serviceLocator(),
        indexOfTicketsSearchSuggestionUc: serviceLocator())
      ..add(const LoadIndexOfTicketList(searchTerms: null, isOpenTicket: true))
      ..add(const LoadSearchSuggestionEvent(isOpenTicket: true))
      ..add(
          const LoadIndexOfTicketList(searchTerms: null, isOpenTicket: false));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> loadMore() async {
      indexOfTicketsListBloc.add(AppendIndexOfTicketList(
          searchTerms: searchController.text, isOpenTicket: selectedTab == 0));
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => indexOfTicketsListBloc,
        ),
      ],
      child: ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
            backgroundColor: ColorWrapper.backgroundColor,
            body: Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 44, top: 24, bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Index of Tickets",
                        style: TextStyleWrapper.textStyle600(
                            fontSize: 20, color: ColorWrapper.onLayerPrimary),
                      ),
                      Row(
                        children: [
                          Text(
                            "Last Updated : ",
                            style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                color: ColorWrapper.onLayerTertiary),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10.0),
                            child: Text(
                              "28 Jan 24, 09:30 AM",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 14,
                                  color: ColorWrapper.onLayerInteractive),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  const Gap(4),
                  Text(
                    "A centralized view of all tickets assigned, created across teams — filter, sort, and manage efficiently.",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BlocBuilder<IndexOfTicketsListBloc,
                          IndexOfTicketsListState>(
                        builder: (context, state) {
                          return WebSegmentControlWrapper(
                              enableBadge: true,
                              enableCount: true,
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 69, vertical: 8),
                              children: [
                                WebSegmentItem(
                                    title: "Open",
                                    count: state.openTicketCount,
                                    isBadge: true),
                                WebSegmentItem(
                                    title: "Closed",
                                    count: state.closeTicketCount,
                                    isBadge: true),
                              ],
                              index: selectedTab,
                              onChange: (value) {
                                setState(() {
                                  selectedTab = value ?? 0;
                                });
                                indexOfTicketsListBloc.add(
                                    LoadSearchSuggestionEvent(
                                        isOpenTicket:
                                            value == 0 ? true : false));
                              });
                        },
                      ),
                      InkWell(
                        onTap: () {
                          context.router
                              .navigate(const TicketHistoryPageRoute());
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset("assets/images/files_icon.svg"),
                            const Gap(8),
                            Text(
                              "Ticket History",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 14, color: ColorWrapper.hitachiRed),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  const Gap(16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          FilterButtonWidget(
                              filterCount: 1,
                              onTap: () {
                                showComingSoonDialog(context);
                              }),
                          const Gap(8),
                          BlocBuilder<IndexOfTicketsListBloc,
                              IndexOfTicketsListState>(
                            builder: (context, state) {
                              if (state.searchStatus.isLoading ||
                                  state.searchStatus.isInitial) {
                                return Container(
                                    height: 40,
                                    width: 328,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: ColorWrapper.borderDefault)),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                          "assets/images/search_icon.svg",
                                        ),
                                        const Gap(8),
                                        Expanded(
                                          child: Text(
                                            "Search",
                                            style:
                                                TextStyleWrapper.textStyle400(
                                                    fontSize: 15,
                                                    color: ColorWrapper
                                                        .onLayerTertiary),
                                          ),
                                        ),
                                        const SmallCircularLoader(),
                                      ],
                                    ));
                              }

                              if (state.searchStatus.isError) {
                                return SizedBox(
                                    height: 40,
                                    child: Center(
                                        child: Text(
                                      state.errorMsg,
                                      maxLines: 10,
                                    )));
                              }

                              if (state.searchStatus.isSuccess) {
                                if (state
                                        .indexOfTicketsSearchSuggestionEntity ==
                                    null) {
                                  return const Text("No Data Found");
                                }
                                return AutocompleteTextFieldWrapper(
                                    inputFormatters: const [],
                                    items: state
                                        .indexOfTicketsSearchSuggestionEntity!
                                        .searchList!
                                        .map((e) {
                                      return DropdownModel(title: e, value: e);
                                    }).toList(),
                                    onChanged: (value) {
                                      searchController.text = value.value;
                                      indexOfTicketsListBloc.add(
                                          LoadIndexOfTicketList(
                                              searchTerms: value.value,
                                              isOpenTicket: selectedTab == 0
                                                  ? true
                                                  : false));
                                    },
                                    onFieldSubmitted: (value) {
                                      indexOfTicketsListBloc.add(
                                          LoadIndexOfTicketList(
                                              searchTerms: value,
                                              isOpenTicket: selectedTab == 0
                                                  ? true
                                                  : false));
                                    },
                                    controller: searchController);
                              }
                              return const Gap(0);
                            },
                          ),
                        ],
                      ),
                      GridListWidget(
                          isGridview: isGridView,
                          onChange: () {
                            setState(() {
                              isGridView = !isGridView;
                            });
                          })
                    ],
                  ),
                  const Gap(16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: SizedBox(
                        width: 100.w,
                        child: Column(
                          children: [
                            selectedTab == 0
                                ? OpenTicketListWidget(
                                    indexOfTicketsListBloc:
                                        indexOfTicketsListBloc,
                                    isGridView: isGridView)
                                : CloseTicketListWidget(
                                    indexOfTicketsListBloc:
                                        indexOfTicketsListBloc,
                                    isGridView: isGridView),
                            BlocBuilder<IndexOfTicketsListBloc,
                                IndexOfTicketsListState>(
                              builder: (context, state) {
                                if (state.status.isLoading ||
                                    state.status.isInitial) {
                                  return const SizedBox();
                                }
                                return Container(
                                  child: (selectedTab == 0
                                          ? ((state.openTicketCount / 10)
                                                  .round() >
                                              state.openTicketPageNumber)
                                          : ((state.closeTicketCount / 10)
                                                  .round() >
                                              state.closeTicketPageNumber))
                                      ? Container(
                                          width: 100.w,
                                          padding: const EdgeInsets.only(
                                              top: 16, bottom: 16),
                                          alignment: Alignment.center,
                                          child: state.isLazyLoading
                                              ? const SmallCircularLoader()
                                              : InkWell(
                                                  onTap: loadMore,
                                                  child: Text(
                                                    "View more",
                                                    style: TextStyleWrapper
                                                        .textStyle600(
                                                            fontSize: 16,
                                                            color: ColorWrapper
                                                                .primaryColor),
                                                  ),
                                                ),
                                        )
                                      : const SizedBox(
                                          height: 16,
                                        ),
                                );
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
