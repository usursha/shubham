import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/card_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/title_value_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/title_wrapper.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class DetailsTabScreen extends StatelessWidget {
  const DetailsTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print("Details build called");
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.atmDetailsStatus,
      onSuccess: (context, state) {
        return SingleChildScrollView(
          child: Column(
            spacing: 16,
            children: [
              // basic details
              AppCardWrapper(
                children: [
                  AppTitleWrapper("Basic Details"),
                  Row(
                    spacing: 16,
                    children: [
                      AppTitleValueWrapper("ATM ID", state.atmDetails!.atmId.nullOrEmptyToNA),
                      AppTitleValueWrapper("Bank Account/WLA", state.atmDetails!.bankAccount.nullOrEmptyToNA),
                      AppTitleValueWrapper("Site Category", state.atmDetails!.siteCategory.nullOrEmptyToNA),
                    ],
                  ),
                  Row(
                    spacing: 16,
                    children: [
                      AppTitleValueWrapper("ATM VPI ID", state.atmDetails!.atmVpiId.nullOrEmptyToNA),
                      AppTitleValueWrapper("Sourcing Strategy", state.atmDetails!.sourcingStrategy.nullOrEmptyToNA),
                      AppTitleValueWrapper("Project Type", state.atmDetails!.projectType.nullOrEmptyToNA),
                    ],
                  ),
                  Row(
                    spacing: 16,
                    children: [
                      AppTitleValueWrapper("PSID", state.atmDetails!.psid.nullOrEmptyToNA),
                      AppTitleValueWrapper("Site Type", state.atmDetails!.siteType.nullOrEmptyToNA),
                      AppTitleValueWrapper("ATM/CRM/UPI", state.atmDetails!.atmCrmUpi.nullOrEmptyToNA),
                    ],
                  ),
                  Row(
                    spacing: 16,
                    children: [
                      AppTitleValueWrapper("ATM Serial Number", state.atmDetails!.serialNo.nullOrEmptyToNA),
                      AppTitleValueWrapper("Site Classification", state.atmDetails!.siteClassification.nullOrEmptyToNA),
                      AppTitleValueWrapper("ATM OEM", state.atmDetails!.atmOem.nullOrEmptyToNA),
                    ],
                  ),

                  /// Do not Delete this Gap widget,
                  /// since there is space param used in column of 8 px,
                  /// In order to get 16 px this dummy widget is used
                  Gap(0),

                  AppTitleWrapper("Milestones"),

                  Row(
                    spacing: 16,
                    children: [
                      AppTitleValueWrapper("ATM Handover Date", state.atmDetails!.atmHandoverDate.nullOrEmptyToNA),
                      AppTitleValueWrapper("Tech Live Date", state.atmDetails!.techLiveDate.nullOrEmptyToNA),
                      AppTitleValueWrapper("Cash Live Date", state.atmDetails!.cashLiveDate.nullOrEmptyToNA),
                    ],
                  ),
                  Row(
                    spacing: 16,
                    children: [
                      AppTitleValueWrapper("ATM Status", state.atmDetails!.atmStatus.nullOrEmptyToNA),
                      AppTitleValueWrapper("Closure Date", state.atmDetails!.closureDate.nullOrEmptyToNA),
                      Spacer(),
                    ],
                  ),
                ],
              ),
              Row(
                spacing: 16,
                children: [
                  Expanded(
                    child: AppCardWrapper(
                      children: [
                        AppTitleWrapper("Location Details"),
                        Row(
                          spacing: 16,
                          children: [
                            AppTitleValueWrapper.half("City", state.atmDetails!.city.nullOrEmptyToNA),
                            AppTitleValueWrapper.half("Site Latitude ", state.atmDetails!.siteLatitude.nullOrEmptyToNA),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            AppTitleValueWrapper.half("Pin Code", state.atmDetails!.pincode.nullOrEmptyToNA),
                            AppTitleValueWrapper.half(
                                "Site Longitude", state.atmDetails!.siteLongitude.nullOrEmptyToNA),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            AppTitleValueWrapper.half("District", state.atmDetails!.district.nullOrEmptyToNA),
                            AppTitleValueWrapper.half("Circle", state.atmDetails!.circle.nullOrEmptyToNA),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            AppTitleValueWrapper.half("State", state.atmDetails!.state.nullOrEmptyToNA),
                            Spacer(),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            AppTitleValueWrapper.half(
                              "Address",
                              state.atmDetails!.address.nullOrEmptyToNA,
                              // labelMaxWidth: 3,
                              // valueFlex: 7,
                            ),
                            // todo: create location widget
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.end,
                            //   children: [
                            //     ConstrainedBox(
                            //       constraints: BoxConstraints(maxHeight: 64, maxWidth: 200),
                            //       child: Placeholder(
                            //         child: Center(
                            //           child: Text('Location'),
                            //         ),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AppCardWrapper(
                      children: [
                        AppTitleWrapper("Parent Branch Details"),
                        Row(
                          spacing: 8,
                          children: [
                            AppTitleValueWrapper.half("City", state.atmDetails!.parentCity.nullOrEmptyToNA),
                            AppTitleValueWrapper.half("State", state.atmDetails!.parentState.nullOrEmptyToNA),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTitleValueWrapper.half("Pin Code", state.atmDetails!.parentPinCode.nullOrEmptyToNA),
                            AppTitleValueWrapper.half("Circle", state.atmDetails!.parentCircle.nullOrEmptyToNA),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTitleValueWrapper.half("District", state.atmDetails!.parentDistrict.nullOrEmptyToNA),
                            Spacer(),
                          ],
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            AppTitleValueWrapper.half(
                              "Address",
                              state.atmDetails!.parentAddress.nullOrEmptyToNA,
                              // labelMaxWidth: 3,
                              // valueFlex: 7,
                            ),
                            // todo: create location widget
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.end,
                            //   children: [
                            //     ConstrainedBox(
                            //       constraints: BoxConstraints(maxHeight: 64, maxWidth: 200),
                            //       child: Placeholder(
                            //         child: Center(
                            //           child: Text('Location'),
                            //         ),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                        const Gap(24)
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                spacing: 16,
                children: [
                  Expanded(
                    child: AppCardWrapper(
                      children: [
                        AppTitleWrapper("Site Details As Per Customer Records"),
                        Row(
                          children: [
                            AppTitleValueWrapper.half("Site Name", state.atmDetails!.siteName.nullOrEmptyToNA),
                            Spacer(),
                          ],
                        ),
                        Row(
                          children: [
                            AppTitleValueWrapper.half(
                                "Site Access hours", state.atmDetails!.siteAccessHours.nullOrEmptyToNA),
                            Spacer(),
                          ],
                        ),
                        Gap(16),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AppCardWrapper(
                      children: [
                        AppTitleWrapper("Landlord Details"),
                        Row(
                          spacing: 8,
                          children: [
                            AppTitleValueWrapper.half("Landlord Name", state.atmDetails!.landlordName.nullOrEmptyToNA),
                            AppTitleValueWrapper.half(
                                "Contact Number", state.atmDetails!.contactNumber.nullOrEmptyToNA),
                          ],
                        ),
                        Row(
                          spacing: 8,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTitleValueWrapper.half("City", state.atmDetails!.landlordCity.nullOrEmptyToNA),
                            AppTitleValueWrapper.half("Email ID", state.atmDetails!.landlordEmailId.nullOrEmptyToNA),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
