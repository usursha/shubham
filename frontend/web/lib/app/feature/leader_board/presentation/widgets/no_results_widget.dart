import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoResultsWidget extends StatelessWidget {
  const NoResultsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Padding(
      padding: const EdgeInsets.only(top:100.0),
      child: SizedBox(
          height: 200,
          width: 200,
          child: SvgPicture.asset('assets/images/no_results.svg',height: 263,width: 235)),
    ),);
  }
}
