import 'package:flutter/material.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({super.key});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 18,
                color: Colors.red,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: 'No Data Found',
                ),
              ],
            ),
          ),
        ),
      );
}
