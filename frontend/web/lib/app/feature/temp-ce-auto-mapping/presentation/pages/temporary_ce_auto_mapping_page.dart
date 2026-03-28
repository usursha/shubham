import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/widgets/on_leave_ce_details_card.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/widgets/temporary_auto_mapping_atms_table.dart';

import '../../../../../Common_Widgets/no_data_found_widget.dart';
import '../widgets/temporary_auto_mapping_atms_filters.dart';
import '../widgets/temporary_auto_mapping_ce_selection.dart';

@RoutePage()
class TemporaryCEAutoMappingPage extends StatelessWidget {
  final String username;
  const TemporaryCEAutoMappingPage({
    super.key,
    @QueryParam('username') this.username = '',
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TemporaryAutoMappingBloc(
          getOnLeaveCEDetailsUc: serviceLocator(),
          getFiltersForTemporaryAutoMappingUc: serviceLocator(),
          getATMsForTemporaryAutoMappingUc: serviceLocator(),
          getCEsForTemporaryAutoMappingUc: serviceLocator(),
          submitCEsForTemporaryAutoMappingUc: serviceLocator())
        ..add(GetOnLeaveCEDetailsEvent(requestModel: UseCaseRequestModel(body: {"excludeCEUsername": username})))
        ..add(GetFiltersEvent(requestModel: UseCaseRequestModel(query: {"userName": username})))
        ..add(GetATMsEvent(requestModel: UseCaseRequestModel(query: {"userName": username})))
        ..add(GetCEsEvent(userId: username)),
      child: __Body(userName: username),
    );
  }
}

class __Body extends StatefulWidget {
  final String userName;
  const __Body({required this.userName});

  @override
  State<__Body> createState() => ___BodyState();
}

class ___BodyState extends State<__Body> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
        context: context,
        builder: (p0, p1, p2) {
          return Scaffold(
              backgroundColor: ColorWrapper.backgroundColor,
              body: Padding(
                padding: const EdgeInsets.only(left: 16, right: 44, top: 24, bottom: 16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Temporary Channel Executive mapping",
                        style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    "Modifications made on this interface will result in permanent changes to the database.",
                    style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
                  ),
                  const Gap(16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16,
                      children: [
                        SizedBox(
                          width: 65.w,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Temporary Mapping change for:",
                                style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
                              ),
                              Expanded(
                                  child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Gap(8),
                                  BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
                                    builder: (context, state) {
                                      if (state.onLeaveCELoadingStatus.isLoading || state.onLeaveCELoadingStatus.isInitial) {
                                        return Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                            height: 120,
                                            width: 65.w,
                                            child: const Center(child: SmallCircularLoader()));
                                      }

                                      if (state.onLeaveCELoadingStatus.isError) {
                                        return SizedBox(
                                          height: 100,
                                          child: Center(
                                            child: Text(
                                              state.errorMessage ?? "Something went wrong",
                                              maxLines: 10,
                                            ),
                                          ),
                                        );
                                      }

                                      if (state.onLeaveCELoadingStatus.isSuccess) {
                                        if (state.onLeaveCE == null) {
                                          return const NoDataFoundWidget();
                                        }
                                        return OnLeaveCECardWidget(width: double.infinity, ce: state.onLeaveCE!);
                                      }
                                      return const Gap(0);
                                    },
                                  ),
                                  const Gap(16),
                                  Text(
                                    "Select ATMs and allocate them to available CEs from the list:",
                                    style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.controlTextColor),
                                  ),
                                  const Gap(8),
                                  const TemporaryAutoMappingAtmsFilters(),
                                  const Gap(8),
                                  Expanded(child: TemporaryAutoMappingATMsTable(onLeaveCEUserName: widget.userName))
                                ],
                              )),
                            ],
                          ),
                        ),
                        const Expanded(
                          child: TemporaryAutoMappingCESelection(),
                        )
                      ],
                    ),
                  ),
                ]),
              ));
        });
  }
}
