import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/app_version_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_indicator/loading_indicator.dart';

class PrivacyTcScreen extends ConsumerStatefulWidget {
  PrivacyTcScreen({
    super.key,
  });

  @override
  _PrivacyTcScreenState createState() => _PrivacyTcScreenState();
}

class _PrivacyTcScreenState extends ConsumerState<PrivacyTcScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(profileController).getPrivacyPolicy();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFFF2F2F2),
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: true,
        title: Text(
          'Privacy / T&C',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 19,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
      ),
      body: ref.watch(profileController).profilePrivacyPolicyResponse != null
          ? SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    SizedBox(
                      height: 7,
                    ),
                    AppVersionWidget(),
                    SizedBox(
                      height: 7,
                    ),
                    Card(
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15),
                            ),
                            color: Colors.white),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Privacy Policy',
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: AppSize.fw600,
                                    color: Color(0XFF2D2D2D),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                "Committed to ensuring the privacy and security of its users' information while providing a seamless experience.",
                                style: GoogleFonts.lato(
                                  textStyle: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: AppSize.fw400,
                                    color: Color(0XFF737373),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              getCardCustome("Information Collection and Use",
                                  "Collects various types of information to optimize its services. This may include personal information such as name, email, and contact details provided during registration, as well as operational data like ATM status, error logs, and location information for service enhancement purposes. We utilize this information to facilitate communication, provide support, improve functionality, and analyze performance to deliver the best possible experience to our users."),
                              SizedBox(
                                height: 10,
                              ),
                              getCardCustome("Data Security",
                                  "We understand the importance of safeguarding your data and employ robust security measures to protect against unauthorized access, alteration, disclosure, or destruction. While we implement industry-standard practices, it's important to note that no method of transmission over the internet or electronic storage is entirely secure. However, we are committed to continuously enhancing our security measures to mitigate risks."),
                              SizedBox(
                                height: 10,
                              ),
                              getCardCustome("Sharing of Information",
                                  "Ops360 does not sell, trade, or rent personal information to third parties. However, we may share aggregated and anonymized data for analytical purposes or to enhance our services. Rest assured, your personal information is treated with the utmost confidentiality and is only used in accordance with this Privacy Policy & Terms of Service."),
                              SizedBox(
                                height: 10,
                              ),
                              getCardCustome("", ""),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Center(
              child: Container(
                  child: SizedBox(
                width: 50,
                height: 50,
                child: LoadingIndicator(
                  indicatorType: Indicator.ballGridPulse,
                  colors: const [Colors.red],
                  strokeWidth: 2,
                  backgroundColor: Colors.transparent,
                ),
              )),
            ),
    );
  }

  Widget getCardCustome(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          subtitle,
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: AppSize.fw400,
              color: Color(0XFF737373),
            ),
          ),
        ),
      ],
    );
  }
}
