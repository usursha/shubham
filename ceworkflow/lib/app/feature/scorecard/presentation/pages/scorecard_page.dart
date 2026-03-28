import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_bloc.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_event.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/bloc/scorecard_state.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/widgets/scorecard_widget.dart';
import 'package:ceworkflow/app/feature/shared_widgets/no_internet_screen.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/accordion_wrapper/accordion_wrapper.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/scaffold_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ScorecardPage extends StatefulWidget {
  ScorecardPage({super.key});

  @override
  State<ScorecardPage> createState() => _ScorecardPageState();
}

class _ScorecardPageState extends State<ScorecardPage> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  MyConnectivity _connectivity = MyConnectivity.instance;
  Map _source = {ConnectivityResult.mobile: false};

  @override
  void initState() {
    super.initState();
    _connectivity.initialise();
    _connectivity.myStream.listen((source) {
      if (mounted) {
        setState(() => _source = source);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWrapper(
        scaffoldKey: scaffoldKey,
        appBar: AppBar(
          leadingWidth: 48,
          leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16, top: 16, left: 16),
              child: SvgPicture.asset(
                "assets/figma_2/icons/back_arrow.svg",
                width: 20.sp,
                height: 20.sp,
              ),
            ),
          ),
          title: Text(
            "My Scorecard",
            style: TextStyleWrapper.textStyle600(color: ColorWrapper.appBarTitleColor, fontSize: 16.sp),
          ),
        ),
        body: _source.keys.toList()[0] == ConnectivityResult.none
            ? NoInternetScreen()
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: BlocProvider(
                  create: (context) => ScoreCardBloc(scoreCardUseCase: serviceLocator())..add(ScoreCardLoadEvent()),
                  child: BlocBuilder<ScoreCardBloc, ScoreCardState>(builder: (context, state) {
                    if (state.status.isLoading) {
                      return const SizedBox(height: 100, child: Center(child: SmallCircularLoader()));
                    }

                    if (state.status.isError) {
                      return SizedBox(height: 100, child: Center(child: Text(state.errorMsg)));
                    }

                    if (state.status.isSuccess) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "*Reward includes Incentive + 3 Month Consistency Bonus",
                            style: TextStyleWrapper.textStyle400(color: Color(0xFF3F51B5), fontSize: 15.sp),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Flexible(
                            child: ListView.builder(
                              // physics: NeverScrollableScrollPhysics(),
                              itemCount: state.scoreCardEntity!.scorecardList.length,
                              itemBuilder: (context, index) {
                                ScoreCardResponseModel scoreCardResponseModel =
                                    state.scoreCardEntity!.scorecardList[index];

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: AccordionWrapper(
                                    controller: ExpansionTileController(),
                                    title: scoreCardResponseModel.title,
                                    borderColor: Colors.transparent,
                                    isExpand: true,
                                    isSelected: state.scoreCardEntity!.scorecardList.length == 1 ? true : false,
                                    trailing: Padding(
                                      padding: const EdgeInsets.only(right: 16, left: 8),
                                      child: state.isScoreCardPanelOpen
                                          ? SvgPicture.asset(
                                              "assets/figma_2/icons/arrow_up_red.svg",
                                              color: ColorWrapper.subTitleColor,
                                            )
                                          : SvgPicture.asset(
                                              "assets/figma_2/icons/arrow_down_red.svg",
                                              color: ColorWrapper.subTitleColor,
                                            ),
                                    ),
                                    childrenBackgroundColor: ColorWrapper.layerLevel2,
                                    children: [
                                      SingleChildScrollView(
                                          child: Column(
                                        children: scoreCardResponseModel.financialYearData.map((item) {
                                          return ScorecardItemWidget(financialYearData: item);
                                        }).toList(),
                                      )),
                                    ],
                                    onExpansionChange: (value) {
                                      print("onExpansionChange $value");
                                      context.read<ScoreCardBloc>().add(ScoreCardPanelToggleEvent(isPanelOpen: value));
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    }

                    return const SizedBox();
                  }),
                ),
              ));
  }
}
