import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class GenerallyAskedQuestions extends StatefulWidget {
  const GenerallyAskedQuestions({super.key});

  @override
  State<GenerallyAskedQuestions> createState() =>
      _GenerallyAskedQuestionsState();
}

class _GenerallyAskedQuestionsState extends State<GenerallyAskedQuestions> {
  final List<String> questions = [
    "How do I reset my password?",
    "Why can’t I see certain ATM sites?",
    "How to reassign tasks when an agent is unavailable?",
    "How do I generate reports?",
    "TOTP setup and common issues",
  ];

  final List<Widget> answers = [
    const HowToResetPassword(),
    const WhyCantISeeATM(),
    const ReassignTask(),
    const Text("Generate reports from the reports section...",
        style: TextStyle(fontSize: 16)),
    const Text("Follow these TOTP setup instructions...",
        style: TextStyle(fontSize: 16)),
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1280.px,
      height: 403.px,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Navigation Menu
          Container(
            width: 308.px,
            height: 403.px,
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
              border: Border(
                right: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
            ),
            child: ListView.separated(
              itemCount: questions.length,
              separatorBuilder: (_, __) =>
                  Divider(color: Colors.grey.shade300, height: 1),
              itemBuilder: (context, idx) {
                bool isSelected = idx == selectedIndex;
                return Material(
                  color: isSelected
                      ? ColorWrapper.whiteColor
                      : ColorWrapper.layerLevel2,
                  child: InkWell(
                    onTap: () => setState(() => selectedIndex = idx),
                    child: Container(
                      height: 56.px,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              questions[idx],
                              style: TextStyleWrapper.textStyle600(
                                fontSize: 14,
                                height: 18 / 14,
                                letterSpacing: -0.08,
                                color: isSelected
                                    ? ColorWrapper.textColor
                                    : ColorWrapper.greyColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              softWrap: true,
                              maxLines: 3,
                            ),
                          ),
                          Gap(4.px),
                          SvgPicture.asset(
                            'assets/images/helpfaq/caret_right_icon.svg',
                            height: 20,
                            width: 20,
                            color: isSelected
                                ? ColorWrapper.activeBackgroundColor
                                : ColorWrapper.greyColorLight,
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Right Scrollable Body
          Expanded(
            child: Scrollbar(
              thumbVisibility: true,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: answers[selectedIndex],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ReassignTask extends StatelessWidget {
  const ReassignTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "How to reassign tasks when an agent is unavailable?",
          style: TextStyleWrapper.textStyle600(fontSize: 18.px),
        ),
        const SizedBox(height: 8),
        Text(
          "When an agent is unavailable, follow these steps to reassign tasks effectively:",
          style: TextStyleWrapper.textStyle400(
            fontSize: 14.px,
            color: ColorWrapper.onLayerSecondary,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.only(left: 2.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
                5,
                (i) => Text(
                      "${i + 1}. ${[
                        "Identify the tasks that need reassignment.",
                        "Review the workload of other agents to find a suitable replacement.",
                        "Communicate with the selected agent to ensure they can take on the additional tasks.",
                        "Update the task management system to reflect the new assignments.",
                        "Notify any stakeholders about the changes to ensure transparency."
                      ][i]}",
                      style: TextStyleWrapper.textStyle400(
                        fontSize: 14.px,
                        color: ColorWrapper.onLayerSecondary,
                      ),
                    )),
          ),
        ),
      ],
    );
  }
}

class HowToResetPassword extends StatelessWidget {
  const HowToResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'How do I reset my password?',
          style: TextStyleWrapper.textStyle600(fontSize: 18.px),
        ),
        Gap(8.px),
        Text(
          "If you need to reset your password, start by visiting the login page. Look for the 'Forgot Password?' link and click on it. You'll be prompted to enter your email address associated with your account. After submitting, check your inbox for a password reset email. Follow the instructions in the email to create a new password. Make sure your new password is strong and secure!",
          style: TextStyleWrapper.textStyle400(
            fontSize: 14.px,
            color: ColorWrapper.onLayerSecondary,
          ),
          softWrap: true,
          overflow: TextOverflow.visible,
        ),
        Gap(4.px),
        Text(
            style: TextStyleWrapper.textStyle400(
              fontSize: 14.px,
              color: ColorWrapper.onLayerSecondary,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
            "To reset your password, go to the sign-in page and find the 'Forgot Password?' option. Click on it and enter your registered email. You'll receive an email with a link to reset your password. Click the link and follow the steps to set a new password. Remember to choose a password that is unique and hard to guess."),
        Gap(4.px),
        Text(
            style: TextStyleWrapper.textStyle400(
              fontSize: 14.px,
              color: ColorWrapper.onLayerSecondary,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
            "Resetting your password is easy! Just head to the login screen and click on 'Forgot Password?'. Enter your email address, and you’ll get a reset link sent to your inbox. Click on that link and follow the prompts to create a new password. Ensure that your new password is both secure and memorable."),
        Gap(16.px),
        Text(
            style: TextStyleWrapper.textStyle400(
              fontSize: 14.px,
              color: ColorWrapper.onLayerSecondary,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
            "Need to reset your password? No problem! Go to the login page and select 'Forgot Password?'. Input your email address, and a reset link will be sent to you. Check your email, click the link, and follow the instructions to set a new password. Make it strong to keep your account safe!"),
        Gap(16.px),
        Text(
            style: TextStyleWrapper.textStyle400(
              fontSize: 14.px,
              color: ColorWrapper.onLayerSecondary,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
            "If you're looking to reset your password, start by navigating to the login page. Once there, you will see a link that says 'Forgot Password?'. Click on that link and enter your email address associated with your account. After submitting your email, you’ll receive an email shortly with detailed instructions on how to reset your password. Be sure to check your spam or junk folder if you don’t see it in your inbox. "),
        Gap(4.px),
      ],
    );
  }
}

class WhyCantISeeATM extends StatelessWidget {
  const WhyCantISeeATM({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Why can’t I see certain ATM sites?',
          style: TextStyleWrapper.textStyle600(fontSize: 18.px),
        ),
        Gap(8.px),
        Text(
          "Lorem ipsum dolor sit amet consectetur. Non ut et a sagittis quisque a hendrerit non. Sit magna elementum fermentum lacus elit. Tellus aliquet ut nibh velit risus vestibulum congue. Iaculis faucibus malesuada lectus egestas lectus scelerisque.",
          style: TextStyleWrapper.textStyle400(
            fontSize: 14.px,
            color: ColorWrapper.onLayerSecondary,
          ),
          softWrap: true,
          overflow: TextOverflow.visible,
        ),
        Gap(16.px),
        Container(
          width: 709.px,
          height: 184.px,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ColorWrapper.layerLevel2,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Wrap(
            runSpacing: 4.px,
            spacing: 4.px,
            children: [
              Image.asset(
                "assets/dummy_images/1.png",
                height: 152.px,
                width: 215.px,
              ),
              Image.asset(
                "assets/dummy_images/2.png",
                height: 152.px,
                width: 215.px,
              ),
              Image.asset(
                "assets/dummy_images/3.png",
                height: 152.px,
                width: 215.px,
              ),
            ],
          ),
        ),
        Text(
            style: TextStyleWrapper.textStyle400(
              fontSize: 14.px,
              color: ColorWrapper.onLayerSecondary,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
            "Sit magna elementum fermentum lacus elit. Tellus aliquet ut nibh velit risus vestibulum congue."),
        Gap(16.px),
      ],
    );
  }
}
