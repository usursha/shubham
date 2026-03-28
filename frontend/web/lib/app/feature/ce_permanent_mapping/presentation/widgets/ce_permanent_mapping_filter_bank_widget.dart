import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/scrollbar_wrapper/scrollbar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/presentation/bloc/ce_permanent_mapping/ce_permanent_mapping_bloc.dart';

class CePermanentMappingFilterBankWidget extends StatelessWidget {
  final double width;
  final double height;
  final CePermanentMappingBloc cePermanentMappingBloc;

  const CePermanentMappingFilterBankWidget({super.key, required this.width, required this.height, required this.cePermanentMappingBloc});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CePermanentMappingBloc, CePermanentMappingState>(
      bloc: cePermanentMappingBloc,
      builder: (context, state) {
        return SizedBox(
          height: height,
          width: width,
          child: VerticalScrollbarWrapper(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                children: state.tempBankList.map((bank) {
                  return InkWell(
                    onTap: () {
                      cePermanentMappingBloc.add(FilterBankClickEvent(
                          model: CePermanentMappingFilterBank(bankName: bank.bankName, count: bank.count, isSelected: !bank.isSelected)));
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
            ),
          ),
        );
      },
    );
  }
}
