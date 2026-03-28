import 'package:ceworkflow/app/models/dashboard_models/search_all_bank_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Search_screen_Controllers/search_screen_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class BankTabWidget extends ConsumerStatefulWidget {
  const BankTabWidget({super.key});

  @override
  ConsumerState<BankTabWidget> createState() => _BankTabWidgetState();
}

class _BankTabWidgetState extends ConsumerState<BankTabWidget> {
  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(searchScreenController).getAllBank();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final allBankResponse = ref.watch(searchScreenController).allBankResponse;
    return ref.watch(searchScreenController).allBankResponse != null
        ? ref.watch(searchScreenController).textEditingController.text.length !=
                0
            ? Expanded(
              child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '${ref.watch(searchScreenController).allBankResponse!.length} found',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFF2D2D2D),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Divider(
                        color: CeColors.borderColor,
                      ),
                      ref.watch(searchScreenController).allBankResponse != null && ref.watch(searchScreenController).allBankResponse!.isNotEmpty
                          ? SizedBox(
                              child: CardWidget(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(15),
                                    ),
                                    color: Colors.white),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 10),
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: ref.watch(searchScreenController).allBankResponse!.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return getCustomeCard(
                                            ref.watch(searchScreenController).allBankResponse![index]);
                                      }),
                                ),
                              ),
                            ))
                          : Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 50, vertical: 94),
                              child: Center(
                                child: SvgPicture.asset(
                                    'assets/images/search_bank_not_found.svg'),
                              ),
                            ),
                    ],
                  ),
                ),
            )
            : Container()
        : Container();
  }

  Widget getCustomeCard(SearchAllBankResponse bank) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) =>
        //         SelectLanguageScreen(),
        //   ),
        // );
      },
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  bank.bank ?? '',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        bank.location ?? '',
                        style: GoogleFonts.lato(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            fontWeight: AppSize.fw400,
                            color: Color(0XFF737373),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Divider(),
        ],
      ),
    );
  }
}
