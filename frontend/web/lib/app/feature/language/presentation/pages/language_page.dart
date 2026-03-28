import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/message_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/card_wrapper/card_wrapper.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:flutter_framework/app/feature/show_dialog_wrapper/dialog_wrapper.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/language/presentation/widgets/language_card.dart';

import '../../../../core/constants/app_translation_keys.dart';
import '../bloc/language/language_bloc.dart';

@RoutePage()
class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  createState() => _LanguagePage();
}

class _LanguagePage extends State<LanguagePage> {
  @override
  void initState() {
    super.initState();
    context.read<LanguageBloc>()
      ..add(const LanguageEvent.fetchLanguages())
      ..add(const LanguageEvent.fetchTranslations(
          AppTranslationsKeys.profileChangeLanguage));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      buildWhen: (previous, current) =>
          previous.profileChangeLanguage != current.profileChangeLanguage,
      builder: (context, state) {
        final tr = state.profileChangeLanguage;
        return ResponsiveSizer(
          builder: (context, ori, sty) {
            return Scaffold(
              backgroundColor: ColorWrapper.controlBGColor,
              body: BlocBuilder<LanguageBloc, LanguageState>(
                builder: (context, state) {
                  if (state.status == BlocStatus.loading) {
                    return Center(
                      child: LoaderWrapper.circularLoader(
                          loaderColor: ColorWrapper.activeBackgroundColor),
                    );
                  }
                  if (state.status == BlocStatus.error) {
                    return const Center(
                        child: Text('Failed to fetch languages'));
                  }
                  // Use the state to build your language selection UI
                  final allLanguages = state.allLanguages;
                  final suggestedLanguages = state.suggestedLanguages;
                  final selectedLanguage = state.selectedLanguage;

                  return SingleChildScrollView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.px),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Change Language",
                          style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.blackColor1,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          "Choose language of your preference.",
                          style: TextStyleWrapper.textStyle400(
                            color: ColorWrapper.greyColorLight,
                            fontSize: 15,
                          ),
                        ),
                        const Gap(16),
                        CardWrapper(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Selected Language',
                                style: TextStyleWrapper.textStyle400(
                                  fontSize: 14,
                                  height: 18 / 14,
                                  letterSpacing: -0.08,
                                ),
                              ),
                              const Gap(4),
                              Container(
                                width: 338.px,
                                height: 40.px,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: ColorWrapper.unSelectedTabColor,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      width: 1,
                                      color: ColorWrapper.onLayerDisabled),
                                ),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    selectedLanguage?.languageName ?? 'English',
                                    style: TextStyleWrapper.textStyle600(
                                      fontSize: 14,
                                      height: 18 / 14,
                                      letterSpacing: -0.08,
                                    ),
                                  ),
                                ),
                              ),
                              const Gap(16),
                              Text(
                                'Suggested language for preference',
                                style: TextStyleWrapper.textStyle600(
                                  fontSize: 16,
                                  height: 20 / 16,
                                ),
                              ),
                              const Gap(16),
                              Wrap(
                                spacing: 16,
                                runSpacing: 16,
                                children: List.generate(
                                    suggestedLanguages.length, (index) {
                                  final language = suggestedLanguages[index];
                                  return SizedBox(
                                    width: 142.px,
                                    child: LanguageCard(
                                      language: language,
                                      isSelected:
                                          selectedLanguage?.languageCode ==
                                              language.languageCode,
                                      bgColor: language.bgColor,
                                      textColor: language.textColor,
                                      onTap: () {
                                        context.read<LanguageBloc>().add(
                                            LanguageEvent.selectLanguage(
                                                language));
                                      },
                                    ),
                                  );
                                }),
                              ),
                              const Gap(16),
                              Text(
                                'Choose a language',
                                style: TextStyleWrapper.textStyle600(
                                  fontSize: 16,
                                  height: 20 / 16,
                                ),
                              ),
                              const Gap(16),
                              Wrap(
                                spacing: 16,
                                runSpacing: 16,
                                children:
                                    List.generate(allLanguages.length, (index) {
                                  final language = allLanguages[index];

                                  return SizedBox(
                                    width: 142.px,
                                    child: LanguageCard(
                                      language: language,
                                      isSelected:
                                          selectedLanguage?.languageCode ==
                                              language.languageCode,
                                      bgColor: language.bgColor,
                                      textColor: language.textColor,
                                      onTap: () {
                                        context.read<LanguageBloc>().add(
                                            LanguageEvent.selectLanguage(
                                                language));
                                      },
                                    ),
                                  );
                                }),
                              ),
                              const Gap(16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ButtonWrapper(
                                    text: 'Update',
                                    onTap: () {
                                      if (selectedLanguage != null) {
                                        DialogWrapper.display(
                                          context: context,
                                          messageType: MessageType.question,
                                          onSubmitClick: () {
                                            context.read<LanguageBloc>().add(
                                                LanguageEvent.selectLanguage(
                                                    selectedLanguage));
                                            DialogWrapper.display(
                                              context: context,
                                              messageType: MessageType.success,
                                              hideCancelButton: true,
                                              onSubmitClick: () {
                                                // context.router.popUntilRoot();

                                                AutoRouter.of(context)
                                                    .replaceAll([HomeRoute()]);
                                                context
                                                    .read<LanguageBloc>()
                                                    .add(LanguageEvent
                                                        .fetchTranslations(
                                                            AppTranslationsKeys
                                                                .profileChangeLanguage));
                                                // context.router
                                                //     .pushAndPopUntil(HomeRoute(),
                                                //         predicate: (route) {
                                                //   print(route.settings.name);
                                                //   return false;
                                                // });
                                              },
                                              onCancelClick: () {},
                                              submitButtonText: 'Okay',
                                              title: 'Success',
                                              subTitle:
                                                  "The language of your application is now set to ${selectedLanguage.languageName}.",
                                            );
                                          },
                                          onCancelClick: () {},
                                          title:
                                              'Selected Language Confirmation',
                                          submitButtonText: 'Yes',
                                          subTitle:
                                              "Are you sure you want to select ${selectedLanguage.languageName} as your language? You can change it later in your profile.",
                                        );
                                      }
                                    },
                                    buttonColor: selectedLanguage == null
                                        ? ColorWrapper.disableControlColor
                                        : ColorWrapper.activeBackgroundColor,
                                  )
                                ],
                              ),
                              const Gap(16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
          context: context,
        );
      },
    );
  }
}
