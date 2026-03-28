import 'dart:convert';

import 'package:ceworkflow/app/core/boot_up/injection_container.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_bloc.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_event.dart';
import 'package:ceworkflow/app/feature/guidelines/presentation/bloc/guidelines_state.dart';
import 'package:ceworkflow/app/feature/shared_widgets/no_internet_screen.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/config/network/network_status.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/scaffold_wrapper/scaffold_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:webview_flutter/webview_flutter.dart';

class GuidelinesPage extends StatefulWidget {
  GuidelinesPage({super.key});

  @override
  State<GuidelinesPage> createState() => _GuidelinesPageState();
}

class _GuidelinesPageState extends State<GuidelinesPage> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final WebViewController controller = WebViewController();

  final String htmlContent = '''
    <!DOCTYPE html>
    <html>
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Flutter WebView</title>
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body class="p-4">
      <h1 class="text-primary">Hello Bootstrap</h1>
      <p>This is loaded from a Flutter string with Bootstrap styles.</p>
      <button class="btn btn-success">Click Me</button>
    </body>
    </html>
  ''';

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
    return ScaffoldWrapper(
        scaffoldKey: scaffoldKey,
      appBar: AppBar(
        leadingWidth: 48,
        leading:  InkWell(
          onTap: ()
          {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16,top: 16,left: 16),
            child: SvgPicture.asset("assets/figma_2/icons/back_arrow.svg",width: 20.sp,height: 20.sp,),
          ),
        ),
        title: Text(
            "Guidelines",
            style: TextStyleWrapper.textStyle600(color: ColorWrapper.appBarTitleColor, fontSize: 16.sp),
          ),
        ),
        body: _source.keys.toList()[0] == ConnectivityResult.none
            ? NoInternetScreen()
            : BlocProvider(
                create: (context) => GuidelinesBloc(guidelinesUseCase: serviceLocator())..add(GuidelinesLoadEvent()),
                child: BlocBuilder<GuidelinesBloc, GuidelinesState>(builder: (context, state) {
                  if (state.status.isLoading) {
                    return const SizedBox(height: 100, child: Center(child: SmallCircularLoader()));
                  }

                  if (state.status.isError) {
                    return SizedBox(height: 100, child: Center(child: Text(state.errorMsg)));
                  }

                  if (state.status.isSuccess) {
                    controller
                      ..setJavaScriptMode(JavaScriptMode.unrestricted)
                      ..loadRequest(
                        Uri.dataFromString(
                          state.guidelinesEntity!.body,
                          mimeType: 'text/html',
                          encoding: Encoding.getByName('utf-8'),
                        ),
                      );
                    return SizedBox.expand(
                      child: WebViewWidget(controller: controller),
                    );
                  }

                  return const SizedBox();
                }),
              ));
  }
}
