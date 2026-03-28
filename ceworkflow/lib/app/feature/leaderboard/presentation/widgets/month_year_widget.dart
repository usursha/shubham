import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';


class MonthYearWidget extends StatelessWidget {
  const MonthYearWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LeaderBoardBloc, LeaderBoardState>(
        listener: (context, state) {
          if(state.isMonthYearUpdate)
          {
            context.read<LeaderBoardBloc>().add(ApplyFilterDataEvent());
          }
        },
        builder: (context, state) {
        return Container(
          width: 100.w,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12,),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 16),
                child: Text(
                  "Select Month",
                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary,fontSize: 18.sp),
                ),
              ),

              Divider(color: ColorWrapper.borderDefault,height: 1,),

              state.monthYearEntity == null ? NoDataFoundWidget() :
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                    child: Column(
                      children: state.monthYearEntity!.monthYearList.map((item){
                        return RadioButtonWrapper(
                            value: item.monthyear,
                            title: item.monthyear,
                            groupValue: state.monthYearSelection,
                            onTap: (value)
                            {
                              context.read<LeaderBoardBloc>().add(MonthYearDropdownSelectionEvent(selectedDate: item.monthyear));
                            });
                      }).toList(),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16,),

              Divider(color: ColorWrapper.borderDefault,height: 1,),

              Padding(
                padding: const EdgeInsets.only(bottom: 16,right: 16,left: 16,top: 12),
                child: ButtonWrapper(
                    text: "Apply",
                    width: 100.w,
                    onTap: ()
                    {
                      context.read<LeaderBoardBloc>().add(MonthBottomSheetToggleEvent());
                      context.read<LeaderBoardBloc>().add(DateDropdownChangeEvent(selectedDate: state.monthYearSelection));
                      Navigator.pop(context);
                    }
                ),
              )
            ],
          ),
        );
      }
    );
  }
}
