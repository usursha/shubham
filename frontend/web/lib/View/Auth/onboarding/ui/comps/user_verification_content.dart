import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ops360/Common_Widgets/error_text_bar.dart';
import 'package:ops360/Common_Widgets/flat_filled_button.dart';
import 'package:ops360/Common_Widgets/outlined_password_text_field.dart';
import 'package:ops360/Common_Widgets/toast.dart';
import 'package:ops360/Utils/navigation_service.dart';
import 'package:ops360/View/Auth/commons/title_text.dart';
import 'package:ops360/View/Auth/constants/constants.dart';
import 'package:ops360/View/Auth/onboarding/controllers/user_verification_controller.dart';
import 'package:ops360/View/Auth/onboarding/controllers/user_verification_states.dart';
import 'package:ops360/View/Auth/onboarding/models/args/user_verification_args.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class UserVerificationContent extends ConsumerWidget {
  final _codeController = TextEditingController(text: '');

  final UserVerificationArgs args;

  UserVerificationContent({super.key, required this.args});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(userVerificationProvider, (previous, next) {
      if (next is VerificationSuccessState) {
        Toast.error('User verified successfully');
        navState!.pop(1);
      }
    });

    var state = ref.watch(userVerificationProvider);

    bool enabled = state is! VerificationInProgressState;

    String? error;
    List<int> errorFields = [];
    if (state is BaseVerificationErrorState) {
      error = state.error.toString();

      if (state is ValidationErrorState) {
        errorFields = state.affectedFields;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 32, 32, 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Row(
            children: [
              Expanded(
                child: TitleText(
                  title: 'Verify yourself to proceed ahead',
                  subtitle: 'You\'ve been sent a code. Enter the code below',
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          OutlinedPasswordTextField(
            label: 'Code',
            hint: 'Enter code here',
            controller: _codeController,
            enabled: enabled,
            error: errorFields.contains(Comps.verificationTokenField)
                ? error
                : null,
          ),
          const SizedBox(height: 16),
          if (error.isNotNullAndWithChars)
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 32.0),
                    child: ErrorTextBar(
                        error: error!, icon: Icons.warning_rounded),
                  ),
                ),
              ],
            ),
          FlatFilledButton(text: 'Verify', onPressed: enabled ? () {} : null)
        ],
      ),
    );
  }
}
