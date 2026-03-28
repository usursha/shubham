import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class OwnerFilterTaskSummery extends ConsumerStatefulWidget {
  const OwnerFilterTaskSummery({super.key});

  @override
  ConsumerState<OwnerFilterTaskSummery> createState() => _OwnerFilterTaskSummeryState();
}

class _OwnerFilterTaskSummeryState extends ConsumerState<OwnerFilterTaskSummery> {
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
                      'Owner',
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
                            children: ref.read(homeScreenController).ownerFilters.map((item){
                              bool isSelected = ref.read(homeScreenController).selectedOwnerFilters.contains(item);
                              return Padding(
                                padding:
                                const EdgeInsets.only(right: 10, bottom: 10),
                                child: ChoiceChip(
                                  backgroundColor: Colors.white,

                                  checkmarkColor: isSelected ? Colors.white : Color(0XFF737373),
                                  showCheckmark: false,
                                  selectedColor: Color(0XFFB1000E),
                                  label: Text(
                                    item.owner,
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
                                        ref.read(homeScreenController).selectedOwnerFilters.add(item);
                                      }else{
                                        ref.read(homeScreenController).selectedOwnerFilters.remove(item);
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
