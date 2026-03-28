import 'package:ceworkflow/app/models/dashboard_models/search_all_bank_model.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/card_widget.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Search_screen_Controllers/search_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class LocationTabWidget extends ConsumerStatefulWidget {
  const LocationTabWidget({super.key});

  @override
  ConsumerState<LocationTabWidget> createState() => _LocationTabWidgetState();
}

class _LocationTabWidgetState extends ConsumerState<LocationTabWidget> {
  @override
  void initState() {
    SystemChannels.textInput.invokeMethod('TextInput.hide');

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(searchScreenController).getAllLocation();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final allLocationResponse =
        ref.watch(searchScreenController).allLocationResponse;

    return allLocationResponse != null
        ? ref.watch(searchScreenController).textEditingController.text.length !=
                0
            ? Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '${allLocationResponse.length} found',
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
              
                    Divider(color: CeColors.borderColor,),
              
                    allLocationResponse != null && allLocationResponse.isNotEmpty
                        ? SizedBox(
                        child: CardWidget(
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15),
                                ),
                                color: Colors.white),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: allLocationResponse.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    return getCustomeCard(
                                        allLocationResponse[index]);
                                  }),
                            ),
                          ),
                        ))  :
                    Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 50, vertical: 94),
                      child: Center(
                        child: SvgPicture.asset(
                            'assets/images/search_location_not_found.svg'),
                      ),
                    ),
                  ],
                ),
              ),
            )
            : Container()
        : Container();
  }

  Widget getCustomeCard(SearchAllBankResponse location) {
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
                  location.location ?? '',
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Text(
                location.bank ?? '',
                style: GoogleFonts.lato(
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: AppSize.fw400,
                    color: Color(0XFF737373),
                  ),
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
