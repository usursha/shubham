import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class VendorFilterTaskSummery extends ConsumerStatefulWidget {
  const VendorFilterTaskSummery({super.key});

  @override
  ConsumerState<VendorFilterTaskSummery> createState() => _VendorFilterTaskSummeryState();
}

class _VendorFilterTaskSummeryState extends ConsumerState<VendorFilterTaskSummery> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
            child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      'Vendor',
                      style: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: AppSize.fw600,
                          color: Color(0XFF2D2D2D),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Expanded(
                        child: SingleChildScrollView(
                          child: Wrap(
                            children: ref.read(homeScreenController).vendorFilters.map((item){
                              bool isSelected = ref.read(homeScreenController).selectedVendorFilters.contains(item);
                              return Padding(
                                padding:
                                const EdgeInsets.only(right: 10, bottom: 10),
                                child: ChoiceChip(
                                  backgroundColor: Colors.white,

                                  checkmarkColor: isSelected ? Colors.white : Color(0XFF737373),
                                  showCheckmark: false,
                                  selectedColor: Color(0XFFB1000E),
                                  label: Text(
                                    item.vendor,
                                    style: GoogleFonts.lato(
                                      textStyle: TextStyle(
                                        fontSize: 16,
                                        fontWeight: AppSize.fw400,
                                        color: isSelected ? Colors.white : Color(0XFF737373),
                                      ),
                                    ),
                                  ),
                                  selected: isSelected,
                                  onSelected: (bool selected) {
                                    setState(() {
                                      if(selected)
                                      {
                                        ref.read(homeScreenController).selectedVendorFilters.add(item);
                                      }else{
                                        ref.read(homeScreenController).selectedVendorFilters.remove(item);
                                      }
                                      ref.read(homeScreenController).notifyListeners();
                                    });
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        )),
                  ],
                ))),
      ],
    );
  }
}
