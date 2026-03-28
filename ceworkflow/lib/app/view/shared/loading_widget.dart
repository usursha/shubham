import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color(0XFFF2F2F2),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 1.0,
                    offset: const Offset(0.0, 2.0)),
              ],
              borderRadius: const BorderRadius.all(
                Radius.circular(200),
              ),
            ),
            height: 235,
            width: 235,
            child: Image(
              image: Svg(
                'assets/images/login/no_internet.svg',
              ),
              width: 154,
              height: 110,
            ),
          ),
          SizedBox(
            height: 40,
          ),
          Text(
            'No Internet Connection',
            style: TextStyle(
              fontSize: 22,
              fontWeight: AppSize.fw700,
              color: AppColor.blackColor,
            ),
          ),
          Text(
            'Check your connection or try again.',
            style: TextStyle(
              fontSize: 15,
              fontWeight: AppSize.fw400,
              color: AppColor.greyLigthColor,
            ),
          ),
        ],
      )),
    );
  }
}
