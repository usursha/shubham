import 'dart:developer';

import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/dashboard_models/update_ticket_hpy_matrix_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mailto/mailto.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomeCardHypMatrixWidget extends ConsumerStatefulWidget {
  Datum? datum;
  int? index;
  CustomeCardHypMatrixWidget({super.key, this.datum, this.index});

  @override
  _CustomeCardHypMatrixWidgetState createState() =>
      _CustomeCardHypMatrixWidgetState();
}

class _CustomeCardHypMatrixWidgetState
    extends ConsumerState<CustomeCardHypMatrixWidget> {
  // bool isExpand = false;
  @override
  Widget build(BuildContext context) {
    return CardWidget(
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(15),
            ),
            color: Colors.white),
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Text(
                    'Level ${widget.datum!.level} ',
                          style: TextStyleWrapper.textStyle600(fontSize: 17.sp)
                  )),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          ref
                              .watch(updateTicketDownTimeController)
                              .changeIsExpandHPY(widget.index);

                          // ref
                          //         .watch(updateTicketDownTimeController)
                          //         .isExpand[widget.index!] =
                          //     !ref
                          //         .watch(updateTicketDownTimeController)
                          //         .isExpand[widget.index!];
                        });
                      },
                      icon: Icon(
                        ref
                                .watch(updateTicketDownTimeController)
                                .isExpandHPY[widget.index!]
                            ? Icons.keyboard_arrow_down
                            : Icons.keyboard_arrow_right,
                        color: Color(0XFFFF0026),
                      ))
                ],
              ),
              ref
                      .watch(updateTicketDownTimeController)
                      .isExpandHPY[widget.index!]
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: widget.datum!.contacts!.length ?? 0,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  getVendorCard(widget.datum!.contacts![index]),
                                ],
                              );
                            }),
                      ],
                    )
                  : Container()
            ],
          ),
        ),
      ),
    );
  }


  Widget getVendorCard(Contact contact) {
    return Container(
      decoration: BoxDecoration(
          border: Border(
              top: BorderSide(
                  color: CeColors.borderColor
              )
          )
      ),
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  '${contact.contactPerson}',
                  style: TextStyleWrapper.textStyle600(fontSize: 16.sp,color: CeColors.valueColor),
                ),
                Text(
                  '${contact.category}',
                  style: TextStyleWrapper.textStyle400(fontSize: 16.sp,color: CeColors.titleColor),
                ),
                SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: ()
            {
              _callNumber(
                atmId: ref.read(updateTicketDownTimeController).updateTicketDownCallResponse!.atmNo ?? "",
                level: widget.datum!.level ?? 0,
                contact: contact.phoneNumber ?? "",
                hpyName: contact.contactPerson!,
              );
            },
            child: SvgPicture.asset("assets/images/phone_call_icon.svg"),
          ),
          SizedBox(width: 8,),
          GestureDetector(
            onTap: ()
            {
              if ((contact.email != "") && (contact.email != null)) {
                _launchEmail(contact.email!);
              }else{
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.red,
                    content: Text('email is empty'),
                  ),
                );
              }
            },
            child: SvgPicture.asset("assets/images/main_icon.svg"),
          )
        ],
      ),
    );
  }


  void openPhone(String phone) async {
    Uri phoneno = Uri.parse('tel:$phone');
    if (await canLaunchUrl(phoneno)) {
      await launchUrl(phoneno);
    } else {
      //cannot launch phone
    }
  }

  _callNumber({required String atmId,
    required int level,
    required String contact,
    required String hpyName}) async {
    //await FlutterPhoneDirectCaller.callNumber(number);
    DialogUtils.showLoader(NavigationService
        .navigatorKey.currentState!.context);
    //await ref.read(updateTicketDownTimeController).postHPYMatrixKnowlarityCall(atmId: atmId, level: level, hpyName: hpyName);
    final Uri phoneUri = Uri(scheme: 'tel', path: contact);
    if (await canLaunch(phoneUri.toString())) {
      await launch(phoneUri.toString());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Could not launch $phoneUri'),
        ),
      );
      throw 'Could not launch $phoneUri';
    }
    Navigator.of(NavigationService
        .navigatorKey.currentState!.context)
        .pop();
  }

  // void _launchEmail(String email) async {
  //   // final url = 'mailto:$email';

  //   String? encodeQueryParameters(Map<String, String> params) {
  //     return params.entries
  //         .map((MapEntry<String, String> e) =>
  //             '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
  //         .join('&');
  //   }

  //   final Uri emailLaunchUri = Uri(
  //     scheme: 'mailto',
  //     path: 'smith@example.com',
  //     query: encodeQueryParameters(<String, String>{
  //       'subject': 'Example Subject & Symbols are allowed!',
  //     }),
  //   );
  //   try {
  //     if (await canLaunchUrl(emailLaunchUri)) {
  //       await launchUrl(emailLaunchUri);
  //     } else {
  //       throw 'Could not launch email app';
  //     }
  //   } catch (e) {
  //     log(e.toString());
  //     // Display a message like "No email app found"
  //   }
  // }

  void _launchEmail(String email, [String subject = '']) async {
    final mailtoLink = Mailto(
      to: ['$email'],
      cc: [],
      subject: '',
      body: '',
    );
    await launch('$mailtoLink');
  }
}
