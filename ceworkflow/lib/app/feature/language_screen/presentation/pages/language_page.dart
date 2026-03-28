import 'package:ceworkflow/app/config/common_colors.dart';
import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/bloc/language_bloc.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/bloc/language_event.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/bloc/language_state.dart';
import 'package:ceworkflow/app/feature/language_screen/presentation/widgets/language_card.dart';
import 'package:ceworkflow/app/feature/shared_widgets/no_internet_screen.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/dashboard.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view/shared/no_data_found_widget.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/bottom_dialog_wrapper/bottom_dialog_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/scaffold_wrapper.dart';

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  MyConnectivity _connectivity = MyConnectivity.instance;
  Map _source = {ConnectivityResult.mobile: false};
  @override
  void initState() {
    super.initState();
    _connectivity.initialise();
    _connectivity.myStream.listen((source) {
      setState(() => _source = source);
    });
  }

  @override
  Widget build(BuildContext context) {
    final languageBloc = LanguageBloc(languageUseCase: serviceLocator())..add(LoadLanguageEvent());
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        showDialog(
          context: context,
          builder: (context) => new AlertDialog(
            title: new Text('Are you sure?'),
            content: new Text('Do you want to exit an App'),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: new Text('No'),
              ),
              TextButton(
                onPressed: () => SystemNavigator.pop(),
                child: new Text('Yes'),
              ),
            ],
          ),
        );
      },
      child: ResponsiveSizer(
          context: context,
          builder: (context, orientation, screenType) {
            return BlocProvider(
              create: (context) => languageBloc,
              child: ScaffoldWrapper(
                  bottomNavigation: _source.keys.toList()[0] == ConnectivityResult.none
                      ? const SizedBox()
                      : BlocBuilder<LanguageBloc, LanguageState>(builder: (context, state) {
                          return Container(
                            color: ColorWrapper.backgroundColor,
                            padding: EdgeInsets.all(16),
                            child: ButtonWrapper(
                                width: 100.w - 36,
                                text: "Select",
                                onTap: () {
                                  BottomSheetDialogWrapper.display(
                                    context: context,
                                    onSubmitClick: () {
                                      Navigator.pop(context);
                                      BottomSheetDialogWrapper.display(
                                        context: context,
                                        onSubmitClick: () {
                                          SharedPrefUtils.saveString(CommonStrings.languageSelected, state.selectedLanguage);
                                          context.setLocale(Locale(state.selectedLanguage));
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => Dashboard()));
                                        },
                                        messageType: MessageType.success,
                                        onCancelClick: () {
                                          Navigator.pop(context);
                                        },
                                        hideCancelButton: true,
                                        submitButtonText: "Yes",
                                        height: 280,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Success",
                                              maxLines: 10,
                                              style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 18.sp),
                                            ),
                                            const SizedBox(
                                              height: 4,
                                            ),
                                            RichText(
                                              textAlign: TextAlign.center,
                                              text: TextSpan(
                                                text: 'The language of your application is now set to ',
                                                style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 16.sp),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text: " ${state.selectedLanguage} ",
                                                    style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 16.sp),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                    messageType: MessageType.question,
                                    onCancelClick: () {
                                      Navigator.pop(context);
                                    },
                                    submitButtonText: "Yes",
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Selected Language Confirmation",
                                          maxLines: 10,
                                          style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 18.sp),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        RichText(
                                          textAlign: TextAlign.center,
                                          text: TextSpan(
                                            text: 'Are you sure you want to select',
                                            style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 16.sp),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text: " ${state.selectedLanguage} ",
                                                style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 16.sp),
                                              ),
                                              TextSpan(
                                                text: 'as your language? You can change it later in your profile.',
                                                style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 16.sp),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  );
                                }),
                          );
                        }),
                  backgroundColor: ColorWrapper.backgroundColor,
                  body: _source.keys.toList()[0] == ConnectivityResult.none
                      ? NoInternetScreen()
                      : GestureDetector(
                          onTap: () {
                            FocusScopeNode currentFocus = FocusScope.of(context);
                            if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
                              currentFocus.focusedChild!.unfocus();
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 16, left: 16, top: 8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  "Choose your preferred language",
                                  style: TextStyleWrapper.textStyle600(fontSize: 18.sp, color: ColorWrapper.onLayerPrimary),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                BlocBuilder<LanguageBloc, LanguageState>(builder: (context, state) {
                                  if (state.status.isLoading || state.status.isInitial) {
                                    return const SizedBox(height: 100, child: Center(child: SmallCircularLoader()));
                                  }

                                  if (state.status.isError) {
                                    return SizedBox(
                                        height: 100,
                                        child: Center(
                                            child: Text(
                                          state.errorMsg,
                                          maxLines: 10,
                                        )));
                                  }

                                  if (state.status.isSuccess) {
                                    if (state.languageEntity == null || state.languageEntity!.languageList.isEmpty) {
                                      return NoDataFoundWidget();
                                    }
                                    return Expanded(
                                      child: Container(
                                          width: 100.w,
                                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                          decoration: BoxDecoration(color: Colors.white, borderRadius: const BorderRadius.all(Radius.circular(8))),
                                          child: GridView.builder(
                                            itemCount: state.languageEntity!.languageList.length,
                                            shrinkWrap: true,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2, // 2 columns
                                              crossAxisSpacing: 12,
                                              mainAxisSpacing: 12,
                                              childAspectRatio: 3 / 1.6, // Width / Height
                                            ),
                                            itemBuilder: (context, index) {
                                              return InkWell(
                                                onTap: () {
                                                  context
                                                      .read<LanguageBloc>()
                                                      .add(SelectLanguageEvent(selectedLanguage: state.languageEntity!.languageList[index].name));
                                                },
                                                child: LanguageCard(
                                                    title: state.languageEntity!.languageList[index].languageLevel,
                                                    subTitle: state.languageEntity!.languageList[index].name,
                                                    backgroundColor: CommonColors.languageCardBgColorList[index],
                                                    titleColor: CommonColors.languageTitleColorList[index],
                                                    isSelected: state.selectedLanguage == state.languageEntity!.languageList[index].name),
                                              );
                                            },
                                          )),
                                    );
                                  }

                                  return const SizedBox();
                                })
                              ],
                            ),
                          ),
                        )),
            );
          }),
    );
  }
}
