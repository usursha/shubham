import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/dual_buttons.dart';
import 'package:ops360/Common_Widgets/flat_filled_button.dart';
import 'package:ops360/Common_Widgets/outlined_dropdown.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:ops360/View/Auth/onboarding/models/args/user_verification_args.dart';

class TestPage extends StatefulWidget {
  static const route = '/testPage';

  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:

            // DualButtons(
            //   positiveButtonText: 'Submit',
            //   negativeButtonText: 'Reset',
            //   onPressedNegativeButton: () {
            //     DialogUtils.showSuccessAlert(context,
            //         title: 'Success !!',
            //         subtitle:
            //             'You have successfully approved the ticket number xxxxxxx. The ticket has been moved to today\'s ticket list.');
            //   },
            //   onPressedPositiveButton: () {
            //     DialogUtils.showFailureAlert(context,
            //         title: 'Failed !!',
            //         subtitle:
            //             'Unable to approve the ticket number xxxxxxx. Please try again');
            //   },
            // ),
            // FlatFilledButton(
            //   text: 'Yes',
            //   onPressed: () {
            //     DialogUtils.showUserVerificationSheet(
            //         context,
            //         UserVerificationArgs(
            //             userId: '1234', username: 'ce_admin', accessToken: 'abc'));
            //   },
            // ),

            OutlinedDropdown(
                items: const [
              'India',
              'USA',
              'France',
              'Japan',
              'Germany',
              'Australia',
              'Canada'
            ],
                onChanged: (val) {
                  debugPrint('val = $val');
                },
                selectedValue: 'India',
                enabled: false,
                label: 'Country'),
      ),
    );
  }
}
