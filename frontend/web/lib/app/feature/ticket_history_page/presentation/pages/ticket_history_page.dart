import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/autocomplete_text_field_wrapper/autocomplete_text_field_wrapper.dart';
import 'package:flutter_framework/app/feature/dropdown_wrapper/models/dropdown_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/coming_soon_dialog.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_button.dart';
import 'package:ops360/Common_Widgets/grid_list_widget.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/ticket_history_page/presentation/bloc/ticket_history_list/ticket_history_list_bloc.dart';
import 'package:ops360/app/feature/ticket_history_page/presentation/widgets/ticket_history_list_widget.dart';

@RoutePage(name: "TicketHistoryPageRoute")
class TicketHistoryPage extends StatefulWidget {
  const TicketHistoryPage({super.key});

  @override
  State<TicketHistoryPage> createState() => _TicketHistoryPageState();
}

class _TicketHistoryPageState extends State<TicketHistoryPage> {
  late TicketHistoryBloc ticketHistoryBloc;
  bool isGridView = false;
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    ticketHistoryBloc = TicketHistoryBloc(
        ticketHistoryListUc: serviceLocator(),
        ticketHistorySearchUc: serviceLocator())
      ..add(const LoadTicketHistoryList(searchTerms: null))
      ..add(const LoadTicketHistorySearch());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Future<void> loadMore() async {
      ticketHistoryBloc
          .add(AppendTicketHistoryList(searchTerms: searchController.text));
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ticketHistoryBloc,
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
                  InkWell(
                    onTap: () {
                      context.router.navigate(const IndexOfTicketsRoute());
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Index of Tickets",
                          style: TextStyleWrapper.textStyle600(
                              fontSize: 14, color: const Color(0xFF8E8E8E)),
                        ),
                        const Gap(8),
                        SvgPicture.asset("assets/images/caret_right.svg"),
                      ],
                    ),
                  ),
                  const Gap(16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Ticket History",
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
                    "View the complete history of ticket activity, including status changes, comments, and assignments.",
                    style: TextStyleWrapper.textStyle400(
                        fontSize: 15, color: ColorWrapper.onLayerSecondary),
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
                          BlocBuilder<TicketHistoryBloc,
                              TicketHistoryListState>(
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
                                      ticketHistoryBloc.add(
                                          LoadTicketHistoryList(
                                              searchTerms: value.value));
                                    },
                                    onFieldSubmitted: (value) {
                                      ticketHistoryBloc.add(
                                          LoadTicketHistoryList(
                                              searchTerms: value));
                                    },
                                    controller: searchController);
                              }
                              return const Gap(0);
                            },
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              // context
                              //     .read<TicketArchiveBloc>()
                              //     .add(const ResetFormEvent());
                              context.router
                                  .navigate(const TicketArchiveRoute());
                            },
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                    "assets/images/file_archive.svg"),
                                const Gap(8),
                                Text(
                                  "Ticket Archive",
                                  style: TextStyleWrapper.textStyle600(
                                      fontSize: 14,
                                      color: ColorWrapper.hitachiRed),
                                )
                              ],
                            ),
                          ),
                          const Gap(16),
                          GridListWidget(
                              isGridview: isGridView,
                              onChange: () {
                                setState(() {
                                  isGridView = !isGridView;
                                });
                              }),
                        ],
                      )
                    ],
                  ),
                  const Gap(16),
                  Row(
                    children: [
                      SvgPicture.asset(
                        "assets/images/Info_icon_outline.svg",
                        color: ColorWrapper.chartIndigo,
                      ),
                      const Gap(8),
                      Text(
                        "The history displayed is limited to the past three months.",
                        style: TextStyleWrapper.textStyle400(
                            fontSize: 15, color: ColorWrapper.chartIndigo),
                      )
                    ],
                  ),
                  const Gap(16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: SizedBox(
                        width: 100.w,
                        child: Column(
                          children: [
                            TicketHistoryListWidget(
                                ticketHistoryBloc: ticketHistoryBloc,
                                isGridView: isGridView),
                            BlocBuilder<TicketHistoryBloc,
                                TicketHistoryListState>(
                              builder: (context, state) {
                                if (state.status.isLoading ||
                                    state.status.isInitial) {
                                  return const SizedBox();
                                }
                                return Container(
                                  child: state.ticketHistoryEntity != null &&
                                          (state.ticketHistoryEntity!
                                                          .totalCount /
                                                      10)
                                                  .round() >=
                                              state.pageNumber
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
