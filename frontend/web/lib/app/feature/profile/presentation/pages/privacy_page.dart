import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/core/utils/values.dart';
import 'package:flutter_framework/app/feature/card_wrapper/card_wrapper.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/profile/presentation/bloc/privacy_policy/privacy_policy_bloc.dart';

@RoutePage()
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PrivacyPolicyBloc(serviceLocator()),
      child: const __Body(),
    );
  }
}

class __Body extends StatefulWidget {
  const __Body();

  @override
  State<__Body> createState() => ___BodyState();
}

class ___BodyState extends State<__Body> {
  @override
  void initState() {
    super.initState();
    context.read<PrivacyPolicyBloc>().add(const PrivacyPolicyEvent.fetch());
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, ori, sty) {
        return Scaffold(
          backgroundColor: ColorWrapper.controlBGColor,
          body: BlocBuilder<PrivacyPolicyBloc, PrivacyPolicyState>(
            builder: (context, state) {
              // if (state.status == BlocStatus.loading) {
              //   return const Center(child: CircularProgressIndicator());
              // } else if (state.privacyPolicy == null) {
              //   return const Center(child: Text("No Privacy Policy Available"));
              // } else if (state.status == BlocStatus.error) {
              //   return const Center(
              //       child: Text("Failed to load Privacy Policy"));
              // } else if (state.status == BlocStatus.success &&
              //     state.privacyPolicy != null) {
              return SingleChildScrollView(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.px),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Privacy / T&C",
                      style: TextStyleWrapper.textStyle600(
                        color: ColorWrapper.blackColor1,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      "Committed to ensuring the privacy and security of its users' information while providing a seamless experience.",
                      style: TextStyleWrapper.textStyle400(
                        color: ColorWrapper.greyColorLight,
                        fontSize: 15,
                      ),
                    ),
                    const Gap(16),
                    CardWrapper(
                      width: double.infinity,
                      // child: Html(
                      //   data: state.privacyPolicy!.content,
                      // ),
                      // child: Text(state.privacyPolicy!.content),
                      child: Column(
                        children: [
                          Gap(8.px),
                          const InfoPanel(
                              title: "Information Collection and Use",
                              content:
                                  "Collects various types of information to optimize its services. This may include personal information such as name, email, and contact details provided during registration, as well as operational data like ATM status, error logs, and location information for service enhancement purposes. We utilize this information to facilitate communication, provide support, improve functionality, and analyze performance to deliver the best possible experience to our users."),
                          Gap(8.px),
                          const InfoPanel(
                              title: "Data Security",
                              content:
                                  "We understand the importance of safeguarding your data and employ robust security measures to protect against unauthorized access, alteration, disclosure, or destruction. While we implement industry-standard practices, it's important to note that no method of transmission over the internet or electronic storage is entirely secure. However, we are committed to continuously enhancing our security measures to mitigate risks."),
                          Gap(8.px),
                          const InfoPanel(
                              title: "Sharing of Information",
                              content:
                                  "Ops360 does not sell, trade, or rent personal information to third parties. However, we may share aggregated and anonymized data for analytical purposes or to enhance our services. Rest assured, your personal information is treated with the utmost confidentiality and is only used in accordance with this Privacy Policy & Terms of Service."),
                          Gap(8.px),
                        ],
                      ),
                    ),
                  ],
                ),
              );
              // } else {
              //   return const SizedBox.shrink();
              // }
            },
          ),
        );
      },
      context: context,
    );
  }
}

class InfoPanel extends StatelessWidget {
  final String title;
  final String content;

  const InfoPanel({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyleWrapper.textStyle600(
            fontSize: 14,
            height: 18 / 14,
            letterSpacing: -0.08,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          content,
          maxLines: null,
          softWrap: true,
          overflow: TextOverflow.visible,
          style: TextStyleWrapper.textStyle400(
            fontSize: 14,
            height: 18 / 14,
            color: ColorWrapper.greyColor,
            letterSpacing: -0.08,
          ),
        ),
      ],
    );
  }
}
