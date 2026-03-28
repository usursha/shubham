import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';

class CePermanentMappingFilterWidget extends StatelessWidget {
  final CePermanentMappingBloc cePermanentMappingBloc;

  const CePermanentMappingFilterWidget({super.key, required this.cePermanentMappingBloc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
      bloc: cePermanentMappingBloc,
      builder: (context, state) {
        print("Filter Builder");
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          width: 630,
          height: 620,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: ColorWrapper.whiteColor,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            "Filters",
                            style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 18),
                          ),
                        ),
                        const Gap(16),
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: SvgPicture.asset(
                            "assets/images/close_icon.svg",
                            width: 20,
                            height: 20,
                            color: ColorWrapper.onLayerTertiary,
                          ),
                        )
                      ],
                    ),
                    const Gap(12),
                  ],
                ),
              ),
              const Divider(
                color: ColorWrapper.borderDefault,
              ),
              const Gap(16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 180,
                        child: Column(
                          children: ["Bank", "City"].map((item) {
                            return InkWell(
                              onTap: () {
                                cePermanentMappingBloc.add(const CePermanentMappingFilterTabEvent(selectedTab: 0));
                              },
                              child: Container(
                                width: 180,
                                height: 42,
                                alignment: Alignment.centerLeft,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                    color: state.selectedFilterTab == item ? const Color(0xFFEFEFEF) : const Color(0xFFFAFAFA),
                                    border: Border.all(color: state.selectedFilterTab == item ? ColorWrapper.borderDefault : Colors.transparent)),
                                child: Text(
                                  item,
                                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 14),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const Gap(16),
                      Expanded(
                        child: LayoutBuilder(builder: (context, constraints) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              VerticalScrollbarWrapper(
                                child: Column(
                                  children: state.bankList.map((bank) {
                                    return InkWell(
                                      onTap: () {
                                        cePermanentMappingBloc.add(FilterBankClickEvent(
                                            model: CePermanentMappingFilterBank(
                                                bankName: bank.bankName, count: bank.count, isSelected: !bank.isSelected)));
                                      },
                                      child: SizedBox(
                                        height: 42,
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                              bank.isSelected ? "assets/images/selected_checkbox.svg" : "assets/images/un_selected_checkbox.svg",
                                            ),
                                            Expanded(
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                                child: Text(
                                                  bank.bankName,
                                                  maxLines: 5,
                                                  style: bank.isSelected
                                                      ? TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.controlTextColor)
                                                      : TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.unSelectedControlColor),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              bank.count,
                                              maxLines: 5,
                                              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.controlTextColor),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              )
                            ],
                          );
                        }),
                      )
                    ],
                  ),
                ),
              ),
              const Gap(16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    OutlineButtonWrapper(text: "Change Mapping", onTap: () {}),
                    const Gap(16),
                    ButtonWrapper(text: "Confirm", onTap: () {}),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
