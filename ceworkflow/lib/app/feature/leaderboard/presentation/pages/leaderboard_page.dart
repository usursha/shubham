import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/core/enums/leaderboard_filter_enum.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/leaderboard_filter_widget.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/leaderboard_list_item.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/month_year_widget.dart';
import 'package:ceworkflow/app/feature/scorecard/presentation/pages/scorecard_page.dart';
import 'package:ceworkflow/app/feature/shared_widgets/no_internet_screen.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/bottom_sheet_wrapper/bottom_sheet_wrapper.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class LeaderboardPage extends StatefulWidget {
  LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();

  final ScrollController _outerController = ScrollController();

  final ScrollController _innerController = ScrollController();

  bool _innerAtEnd = false;

  MyConnectivity _connectivity = MyConnectivity.instance;
  Map _source = {ConnectivityResult.mobile: false};

  @override
  void initState() {
    super.initState();

    _innerController.addListener(() {
      if (_innerController.offset >= _innerController.position.maxScrollExtent &&
          !_innerController.position.outOfRange) {
        // setState(() {
          _innerAtEnd = true;
        // });
      } else {
        // setState(() {
          _innerAtEnd = false;
        // });
      }
    });

    _connectivity.initialise();
    _connectivity.myStream.listen((source) {
      setState(() => _source = source);
    });
  }

  @override
  void dispose() {
    _outerController.dispose();
    _innerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor:  Colors.transparent, // Color of the status bar
        statusBarIconBrightness:  Brightness.light, // Icons color
      ),
    );
    final leaderboardBloc = LeaderBoardBloc(monthYearUseCase: serviceLocator(),loadFilterDataUseCase: serviceLocator(),applyFilterDataUseCase: serviceLocator())..add(MonthYearLoadEvent())..add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
    Future<void> _loadMore() async {
      leaderboardBloc.add(AppendLazyLoaderDataEvent(searchTerm: searchController.text));
    }


    return BlocProvider(
      create: (context) => leaderboardBloc,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
          body: _source.keys.toList()[0] == ConnectivityResult.none ? NoInternetScreen() : NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (_innerAtEnd && notification is UserScrollNotification) {
                // Manually scroll outer when inner is done
                if (_outerController.position.pixels < _outerController.position.maxScrollExtent) {
                  _outerController.jumpTo(_outerController.offset + 130);
                  return true;
                }
              }
              return false;
            },
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: ColorWrapper.blackColor,
                    image: DecorationImage(
                      image: AssetImage("assets/figma_2/images/leaderboard_bg.png"),
                      // fit: BoxFit.none,
                      alignment: Alignment.topCenter
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
            
                      SizedBox(height: 4.h,),
            
                      Container(
                        height: 6.h,
                        width: 100.w,
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: ()
                                  {
                                    Navigator.pop(context);
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 10,top: 10,right: 8),
                                    child: SvgPicture.asset("assets/figma_2/icons/back_arrow.svg",width: 20.sp,height: 20.sp,color: Colors.white,),
                                  ),
                                ),
                                Text(
                                  "Leaderboard",
                                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.whiteColor,fontSize: 16.sp),
                                ),
                              ],
                            ),
            
                            BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                              bloc: leaderboardBloc,
                                builder: (context, state) {
                                return InkWell(
                                  onTap: ()
                                  {
                                    context.read<LeaderBoardBloc>().add(MonthBottomSheetToggleEvent());
                                    BottomSheetWrapper.simpleBottomSheet(
                                        context: context,
                                      onCancel: ()
                                        {
                                          leaderboardBloc.add(MonthBottomSheetToggleEvent());
                                          leaderboardBloc.add(MonthClearEvent());
                                          Navigator.pop(context);
                                        },
                                      child: BlocProvider.value(
                                          value: leaderboardBloc,
                                          child: MonthYearWidget())
                                    );
                                  },
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        state.selectedDate,
                                        style: TextStyleWrapper.textStyle400(color: ColorWrapper.whiteColor,fontSize: 16.sp),
                                      ),
            
                                      const SizedBox(width: 4,),
            
                                      SvgPicture.asset(state.isMonthBottomSheetOpen ? "assets/figma_2/icons/arrow_up_red.svg" : "assets/figma_2/icons/arrow_down_red.svg", height: 20.sp,width: 20.sp,)
                                    ],
                                  ),
                                );
                              }
                            ),
                          ],
                        ),
                      ),
            
                      Expanded(
                        // height: 100.h - 85,
                        child: SingleChildScrollView(
                          controller: _outerController,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              SizedBox(height: 14.h,),
            
                              Container(
                                width: 100.w,
                                height: 100.h - 94,
                                decoration: BoxDecoration(
                                  color: ColorWrapper.whiteColor,
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(24))
                                ),
                                child: SizedBox(
                                  width: 100.w,
                                  // height: 100.h - 48,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
            
                                      const SizedBox(height: 12,),
                                      SvgPicture.asset("assets/figma_2/icons/bottomsheet_pull_icon.svg"),
            
                                      Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: Border(
                                              top: BorderSide(
                                                color: ColorWrapper.borderDefault
                                              ),
                                              bottom: BorderSide(
                                                  color: ColorWrapper.borderDefault
                                              )
                                            )
                                          ),
                                          child: Row(
                                            children: [
                                              InkWell(
                                                onTap:()
                                                {
                                                  // context.read<LeaderBoardBloc>().add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.none));
            
                                                  BottomSheetWrapper.simpleBottomSheet(
                                                      context: context,
                                                      height: 80.h,
                                                      onCancel: ()
                                                      {
                                                        leaderboardBloc.add(CancelFilterEvent());
                                                        Navigator.pop(context);
                                                      },
                                                      child: BlocProvider.value(
                                                        value: leaderboardBloc,
                                                          child: LeaderboardFilterWidget()
                                                      ),
                                                  );
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 6.75,vertical: 8.75),
                                                  height: 5.h,
                                                  width: 36,
                                                  decoration: BoxDecoration(
                                                    border: Border(
                                                      right: BorderSide(
                                                        color: ColorWrapper.borderDefault
                                                      )
                                                    )
                                                  ),
                                                  child: SvgPicture.asset("assets/figma_2/icons/filter_icon.svg"),
                                                ),
                                              ),
            
                                              BlocConsumer<LeaderBoardBloc, LeaderBoardState>(
                                                bloc: leaderboardBloc,
                                                listener: (context, state) {
                                                  if(state.isTabUpdate)
                                                  {
                                                    leaderboardBloc.add(ApplyFilterDataEvent());
                                                  }
                                                },
                                                builder: (context, state) {
                                                  return Row(
                                                    children: ['ce','cm','scm','zh'].map((role)
                                                    {
                                                      return InkWell(
                                                        onTap: ()
                                                        {
                                                          FocusScope.of(context).requestFocus(new FocusNode());
                                                          searchController.text = "";
                                                          leaderboardBloc.add(RoleTabChangeEvent(role: role));
                                                        },
                                                        child: Container(
                                                          alignment: Alignment.center,
                                                          width: (100.w - (32 + 36)) / 4,
                                                          height: 5.h,
                                                          decoration: BoxDecoration(
                                                            border: Border(
                                                              bottom: BorderSide(
                                                                color: state.selectedRole == role ? ColorWrapper.redColor : ColorWrapper.whiteColor,
                                                                width: 3
                                                              )
                                                            )
                                                          ),
                                                          child: Text(
                                                            role.toUpperCase(),
                                                            style: state.selectedRole == role ? TextStyleWrapper.textStyle600(color: ColorWrapper.redColor) : TextStyleWrapper.textStyle400(color: ColorWrapper.blackColor),
                                                          ),
                                                        ),
                                                      );
                                                    }).toList(),
                                                  );
                                                }
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
            
                                      Container(
                                        padding: EdgeInsets.symmetric(horizontal: 16),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
            
                                            SearchBarWrapper(
                                              inputFormatters: [
                                                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                                              ],
                                                copy: false,
                                                paste: false,
                                                cut: false,
                                                selectAll: false,
                                                controller: searchController,
                                                enableSearchIcon: true,
                                                enableMicIcon: true,
                                                hintText: "Search",
                                                onChange: (value)
                                                {
                                                  leaderboardBloc.add(ApplyFilterDataEvent(searchTerm: value));
                                                }
                                            ),
            
                                            const SizedBox(height: 16,),
            
                                            Text(
                                              "*Reward includes Incentive + 3 Month Consistency Bonus",
                                              style: TextStyleWrapper.textStyle400(fontSize: 14.5.sp,color: Color(0xFF3F51B5)),
                                            ),
            
                                            const SizedBox(height: 12,),
            
                                            Container(
                                              height: 100.h - 290,
                                              width: 100.w,
                                              child: BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                                                  bloc: leaderboardBloc,
                                                  builder: (context, state) {
                                                    if(state.recordStatus.isLoading || state.recordStatus.isInitial)
                                                    {
                                                      return const SizedBox(height: 100,child: Center(child: SmallCircularLoader()));
                                                    }
            
                                                    if(state.recordStatus.isError)
                                                    {
                                                      return SizedBox(height: 100,child: Center(child: Text(state.errorMsg,maxLines: 10,)));
                                                    }
            
                                                    if(state.recordStatus.isSuccess)
                                                    {
                                                      return Container(
                                                        height: 100.h - 290,
                                                        width: 100.w,
                                                        child: state.records.isEmpty ? NoDataFoundWidget() :
                                                        SingleChildScrollView(
                                                          controller: _innerController,
                                                          child: Column(
                                                            children: [
                                                              Column(
                                                                children: state.records.map((item){
                                                                  Color headerColor = Color(0xFFF2F2F2);
                                                                  Widget rankWidget = const SizedBox();
            
                                                                  if(item.allIndiaRank == 1)
                                                                  {
                                                                    rankWidget = SvgPicture.asset("assets/figma_2/icons/rank_1.svg",width: 20.sp,height: 20.sp,);
                                                                    headerColor = Color(0xFFFFFBEB);
                                                                  } else if(item.allIndiaRank == 2)
                                                                  {
                                                                    rankWidget = SvgPicture.asset("assets/figma_2/icons/rank_2.svg",width: 20.sp,height: 20.sp,);
                                                                    headerColor = Color(0xFFEEF7FF);
                                                                  }else if(item.allIndiaRank == 3)
                                                                  {
                                                                    rankWidget = SvgPicture.asset("assets/figma_2/icons/rank_3.svg",width: 20.sp,height: 20.sp,);
                                                                    headerColor = Color(0xFFFFF7EF);
                                                                  }else{
                                                                    rankWidget = Container(
                                                                      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 2),
                                                                      decoration: BoxDecoration(
                                                                        color: ColorWrapper.whiteColor,
                                                                        borderRadius: BorderRadius.all(Radius.circular(4)),
                                                                      ),
                                                                      child: Text(
                                                                        "#${item.allIndiaRank}",
                                                                        style: TextStyleWrapper.textStyle400(
                                                                            color: ColorWrapper.controlHeadingTextColor,
                                                                            fontSize: 14.sp
                                                                        ),
                                                                      ),
                                                                    );
                                                                  }
                                                                  return Container(
                                                                    child: Column(
                                                                      children: [
                                                                        Container(
                                                                          width: 100.w,
                                                                          margin: EdgeInsets.symmetric(vertical: 4),
                                                                          decoration: BoxDecoration(
                                                                            borderRadius: BorderRadius.all(Radius.circular(8)),
                                                                            border: Border.all(color: ColorWrapper.borderDefault,width: 0.5),
                                                                          ),
                                                                          child: Column(
                                                                            children: [
                                                                              Container(
                                                                                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 2),
                                                                                decoration: BoxDecoration(
                                                                                  color: headerColor,
                                                                                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                                                                                ),
                                                                                height: 4.h,
                                                                                child: Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                                                  children: [
                                                                                    Row(
                                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                                                      children: [
                                                                                        Text(
                                                                                          "Rank:",
                                                                                          style: TextStyleWrapper.textStyle400(
                                                                                              color: ColorWrapper.onLayerSecondary,
                                                                                              fontSize: 14.sp
                                                                                          ),
                                                                                        ),
                                                                                        const SizedBox(width: 4,),
                                                                                        rankWidget,
                                                                                      ],
                                                                                    ),

                                                                                    Row(
                                                                                      children: [
                                                                                        Text(
                                                                                          "Incentive: ",
                                                                                          style: TextStyleWrapper.textStyle400(
                                                                                              color: ColorWrapper.onLayerSecondary,
                                                                                              fontSize: 14.sp
                                                                                          ),
                                                                                        ),
                                                                                        const SizedBox(width: 4,),
                                                                                        Text(
                                                                                          "₹${item.rankChildren.isEmpty ? 0 : item.rankChildren.first.incentiveAmount}",
                                                                                          style: TextStyleWrapper.textStyle600(
                                                                                              color: ColorWrapper.chartIndigo,
                                                                                              fontSize: 15.sp
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              ),

                                                                              Column(
                                                                                children: item.rankChildren.map((subItem){
                                                                                  return LeaderboardListItem(rankChild: subItem,allIndiaRank: item.allIndiaRank,enableBorder: item.rankChildren.indexOf(subItem) != item.rankChildren.length - 1,searchText: searchController.text,);
                                                                                }).toList(),
                                                                              )

                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                }).toList(),
                                                              ),
                                                              state.applyFilterDataEntity!.count > 10 ?
                                                                Container(
                                                                  width: 100.w,
                                                                      height: 100,
                                                                      padding: EdgeInsets.only(top: 16,bottom: 48 + 16),
                                                                      alignment: Alignment.center,
                                                                      child: state.isLazyLoading
                                                                          ? SmallCircularLoader()
                                                                          : InkWell(
                                                                        onTap: _loadMore,
                                                                        child: Text(
                                                                          "View more",
                                                                          style: TextStyleWrapper.textStyle600(color: ColorWrapper.primaryColor),
                                                                        ),
                                                                      ),
                                                                    ) : const SizedBox(height: 60,)
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    return NoDataFoundWidget();
                                                  }
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      )
            
                    ],
                  ),
                ),
                InkWell(
                  onTap: ()
                  {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => ScorecardPage()));
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 8),
                    height: 40,
                    width: 145,
                    // padding: EdgeInsets.symmetric(horizontal: 12,vertical: 11),
                    decoration: BoxDecoration(
                      color: ColorWrapper.primaryColor,
                      borderRadius: BorderRadius.all(Radius.circular(8))
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset("assets/figma_2/icons/scorecard_icon.svg"),
                        const SizedBox(width: 8,),
                        Text(
                          "My Scorecard",
                          style: TextStyleWrapper.textStyle600(fontSize: 14,color: ColorWrapper.whiteColor),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
      ),
    );
  }
}
