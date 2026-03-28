import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';
import 'package:flutter_framework/app/feature/card_wrapper/card_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_mapping_atm_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/presentation/bloc/ce_mapping_bloc.dart';
import 'package:ops360/app/feature/ce_mapping/presentation/bloc/ce_mapping_event.dart';
import 'package:ops360/app/feature/ce_mapping/presentation/bloc/ce_mapping_state.dart';

class CeMappingScreen extends StatefulWidget {
  const CeMappingScreen({super.key});

  @override
  State<CeMappingScreen> createState() => _CeMappingScreenState();
}

class _CeMappingScreenState extends State<CeMappingScreen> {
  ScrollController scrollController =
      ScrollController(initialScrollOffset: -1, keepScrollOffset: true);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => CeMappingBloc(
                  ceListLoadUseCase: serviceLocator(),
                )..add(LoadCEsEvent())),
      ],
      child: ResponsiveSizer(
          context: context,
          builder: (context, orientation, screenType) {
            return Scaffold(
              backgroundColor: const Color(0XFFF2F2F2),
              body: RawScrollbar(
                thumbVisibility: true,
                controller: scrollController,
                thumbColor: Colors.grey[800],
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: 20, right: 20, top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 20,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text("Initiate Channel Executive mapping",
                                    style: GoogleFonts.lato(
                                      textStyle: TextStyleWrapper.textStyle400(
                                        fontSize: 20,
                                        color: const Color(0XFF2D2D2D),
                                      ),
                                    )),
                                Text(
                                  "To begin the mapping of Channel Executives, please provide the following information:",
                                  style: GoogleFonts.lato(
                                    textStyle: TextStyleWrapper.textStyle400(
                                      fontSize: 16,
                                      color: const Color(0XFF737373),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: const Color(0xFFFCF1E6),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(8)),
                              border:
                                  Border.all(color: const Color(0xFFEC942D))),
                          child: Row(
                            children: [
                              SvgPicture.asset("assets/images/Info_icon.svg"),
                              const SizedBox(
                                width: 5,
                              ),
                              Text(
                                "Modifications made on this interface will result in permanent changes to the database.",
                                maxLines: 3,
                                style: TextStyleWrapper.textStyle600(
                                    color: const Color(0xFF4D4D4D)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 18,
                        ),
                        CardWrapper(
                          width: 65.w,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                "Exited Channel Executive:",
                                style: TextStyleWrapper.textStyle600(
                                  fontSize: 15,
                                  color: const Color(0XFF000000),
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              BlocBuilder<CeMappingBloc, CeMappingState>(
                                  builder: (context, state) {
                                if (state.exitedCeStatus.isLoading) {
                                  return const SmallCircularLoader();
                                }

                                if (state.exitedCeStatus.isError) {
                                  return Text(state.errorMsg);
                                }

                                if (state.exitedCeStatus.isSuccess) {
                                  return Column(
                                    children: [
                                      Container(
                                        // padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: const Color(0xFFD9D9D9)),
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(8))),
                                        width: 60.w,
                                        child: Column(
                                          children: [
                                            DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10),
                                                value: state.selectedExitedCe ==
                                                        ""
                                                    ? null
                                                    : state.selectedExitedCe,
                                                isDense: false,
                                                focusColor:
                                                    const Color(0xFFFFFFFF),
                                                isExpanded: true,
                                                icon: SvgPicture.asset(
                                                    "assets/images/caret_down.svg"),
                                                hint: Text(
                                                  "Select Exited Channel Executive:",
                                                  style: TextStyleWrapper
                                                      .textStyle500(
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                onChanged: (value) {
                                                  context
                                                      .read<CeMappingBloc>()
                                                      .add(LoadMappingCEsEvent(
                                                          ceName: value ?? ""));
                                                },
                                                items: state
                                                    .exitedCEListEntity!.ceList
                                                    .map((CeListResponseModel
                                                        item) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: item.ceUserId,
                                                    child: Text(
                                                        item.displayName,
                                                        style: TextStyleWrapper
                                                            .textStyle400(
                                                                fontSize: 15)),
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                    ],
                                  );
                                }

                                return const SizedBox();
                              }),
                              BlocBuilder<CeMappingBloc, CeMappingState>(
                                  builder: (context, state) {
                                if (state.selectedExitedCe == "" ||
                                    state.selectedExitedCe == null) {
                                  return const SizedBox();
                                }
                                return Text(
                                  "Mapping for Channel Executive:",
                                  style: TextStyleWrapper.textStyle600(
                                    fontSize: 15,
                                    color: const Color(0XFF000000),
                                  ),
                                );
                              }),
                              const SizedBox(
                                height: 10,
                              ),
                              BlocBuilder<CeMappingBloc, CeMappingState>(
                                  builder: (context, state) {
                                if (state.mappingCeStatus.isLoading) {
                                  return const SmallCircularLoader();
                                }

                                if (state.mappingCeStatus.isError) {
                                  return Text(state.errorMsg);
                                }

                                if (state.mappingCeStatus.isSuccess) {
                                  return Column(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: const Color(0xFFD9D9D9)),
                                            borderRadius:
                                                const BorderRadius.all(
                                                    Radius.circular(8))),
                                        width: 60.w,
                                        child: Column(
                                          children: [
                                            DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10),
                                                value:
                                                    state.selectedMappingCe ==
                                                            ""
                                                        ? null
                                                        : state
                                                            .selectedMappingCe,
                                                isDense: false,
                                                icon: SvgPicture.asset(
                                                    "assets/images/caret_down.svg"),
                                                focusColor:
                                                    const Color(0xFFFFFFFF),
                                                isExpanded: true,
                                                hint: Text(
                                                  "Select Mapping for Channel Executive:",
                                                  style: TextStyleWrapper
                                                      .textStyle500(
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                borderRadius:
                                                    const BorderRadius.all(
                                                        Radius.circular(8)),
                                                onChanged: (value) {
                                                  context
                                                      .read<CeMappingBloc>()
                                                      .add(MappingCeChangeEvent(
                                                          ceName: value ?? ""));
                                                  context
                                                      .read<CeMappingBloc>()
                                                      .add(ATMsLoadEvent(
                                                          ceName: state
                                                                  .selectedExitedCe ??
                                                              ""));
                                                },
                                                items: state
                                                    .mappingCEListEntity!.ceList
                                                    .map((CeListResponseModel
                                                        item) {
                                                  return DropdownMenuItem<
                                                      String>(
                                                    value: item.ceUserId,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(item.displayName,
                                                            style: TextStyleWrapper
                                                                .textStyle400(
                                                                    fontSize:
                                                                        15)),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(5),
                                                          decoration: const BoxDecoration(
                                                              color: Color(
                                                                  0xFFF2F2F2),
                                                              borderRadius: BorderRadius
                                                                  .all(Radius
                                                                      .circular(
                                                                          4))),
                                                          child: Row(
                                                            children: [
                                                              Text(
                                                                "Assigned ATMs:",
                                                                style: TextStyleWrapper
                                                                    .textStyle500(
                                                                  fontSize: 13,
                                                                ),
                                                              ),
                                                              Text(
                                                                " ${item.atmCount}",
                                                                style: TextStyleWrapper
                                                                    .textStyle500(
                                                                  fontSize: 13,
                                                                  color: const Color(
                                                                      0xFFFF0026),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                    ],
                                  );
                                }

                                return const SizedBox();
                              }),
                              BlocBuilder<CeMappingBloc, CeMappingState>(
                                  builder: (context, state) {
                                if (state.mappingCeStatus.isSuccess) {
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      state.selectedAtmList.isEmpty
                                          ? Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "ATM List:",
                                                  style: TextStyleWrapper
                                                      .textStyle600(
                                                    fontSize: 15,
                                                    color:
                                                        const Color(0XFF000000),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                Text(
                                                  "Select ATMs from the list",
                                                  style: TextStyleWrapper
                                                      .textStyle400(
                                                    fontSize: 14,
                                                    color:
                                                        const Color(0XFF000000),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    if (state
                                                        .atmsStatus.isSuccess) {
                                                      atmListDialog(
                                                          context: context,
                                                          atmList: state
                                                              .atmListEntity!
                                                              .atmList,
                                                          defaultSelectedAtms:
                                                              state
                                                                  .selectedAtmList,
                                                          onSubmit: (List<
                                                                  String>
                                                              selectedAtms) {
                                                            if (selectedAtms
                                                                .isNotEmpty) {
                                                              context
                                                                  .read<
                                                                      CeMappingBloc>()
                                                                  .add(SaveSelectedAtmEvent(
                                                                      selectedAtm:
                                                                          selectedAtms));
                                                              Navigator.pop(
                                                                  context);
                                                            } else {
                                                              const snackBar =
                                                                  SnackBar(
                                                                content: Text(
                                                                    'Please Select ATMs'),
                                                              );
                                                              ScaffoldMessenger
                                                                      .of(
                                                                          context)
                                                                  .showSnackBar(
                                                                      snackBar);
                                                            }
                                                          });
                                                    } else {
                                                      const snackBar = SnackBar(
                                                        content: Text(
                                                            'Please Select ATMs from the list'),
                                                      );
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                              snackBar);
                                                    }
                                                  },
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 10,
                                                        vertical: 10),
                                                    decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: const Color(
                                                                0xFFD9D9D9)),
                                                        borderRadius:
                                                            const BorderRadius
                                                                .all(
                                                                Radius.circular(
                                                                    8))),
                                                    width: 60.w,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          "Select",
                                                          style:
                                                              TextStyleWrapper
                                                                  .textStyle400(
                                                            fontSize: 14,
                                                            color: const Color(
                                                                0XFF737373),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        SvgPicture.asset(
                                                            "assets/images/caret_down.svg"),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                              ],
                                            )
                                          : Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Selected ATMs",
                                                      style: TextStyleWrapper
                                                          .textStyle600(
                                                        fontSize: 15,
                                                        color: const Color(
                                                            0XFF000000),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        if (state.atmsStatus
                                                            .isSuccess) {
                                                          atmListDialog(
                                                              context: context,
                                                              atmList: state
                                                                  .atmListEntity!
                                                                  .atmList,
                                                              defaultSelectedAtms:
                                                                  state
                                                                      .selectedAtmList,
                                                              onSubmit: (List<
                                                                      String>
                                                                  selectedAtms) {
                                                                if (selectedAtms
                                                                    .isNotEmpty) {
                                                                  context
                                                                      .read<
                                                                          CeMappingBloc>()
                                                                      .add(SaveSelectedAtmEvent(
                                                                          selectedAtm:
                                                                              selectedAtms));
                                                                  Navigator.pop(
                                                                      context);
                                                                } else {
                                                                  const snackBar =
                                                                      SnackBar(
                                                                    content: Text(
                                                                        'Please Select ATMs'),
                                                                  );
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                          snackBar);
                                                                }
                                                              });
                                                        } else {
                                                          const snackBar =
                                                              SnackBar(
                                                            content: Text(
                                                                'Please Select ATMs from the list'),
                                                          );
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                                  snackBar);
                                                        }
                                                      },
                                                      child: const Text(
                                                        "Edit",
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            color: Color(
                                                                0xFFFF0026),
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            decoration:
                                                                TextDecoration
                                                                    .underline),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                Wrap(
                                                  alignment:
                                                      WrapAlignment.start,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.start,
                                                  children: state
                                                      .selectedAtmList
                                                      .map((atm) {
                                                    return Container(
                                                      width: 18.w,
                                                      margin:
                                                          const EdgeInsets.only(
                                                              bottom: 10,
                                                              right: 10),
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color: const Color(
                                                                  0xFFD9D9D9)),
                                                          borderRadius:
                                                              const BorderRadius
                                                                  .all(Radius
                                                                      .circular(
                                                                          8))),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 16,
                                                          vertical: 10),
                                                      child: Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                              "assets/images/atm_icon_red.svg"),
                                                          const SizedBox(
                                                            width: 10,
                                                          ),
                                                          Text(
                                                            atm,
                                                            style: TextStyleWrapper
                                                                .textStyle400(
                                                                    fontSize:
                                                                        15,
                                                                    color: const Color(
                                                                        0xFF2D2D2D)),
                                                          )
                                                        ],
                                                      ),
                                                    );
                                                  }).toList(),
                                                ),
                                              ],
                                            ),
                                    ],
                                  );
                                }

                                return const SizedBox();
                              }),
                              const SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  BlocBuilder<CeMappingBloc, CeMappingState>(
                                      builder: (context, state) {
                                    if (state.selectedExitedCe == null ||
                                        state.selectedExitedCe == "") {
                                      return const SizedBox(
                                        width: 0,
                                      );
                                    }

                                    return Row(
                                      children: [
                                        OutlineButtonWrapper(
                                            text: "Reset",
                                            // height: 40,
                                            isLoading: false,
                                            onTap: () {
                                              context
                                                  .read<CeMappingBloc>()
                                                  .add(ClearCeMappingEvent());
                                            }),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                      ],
                                    );
                                  }),
                                  BlocConsumer<CeMappingBloc, CeMappingState>(
                                      listener: (context, state) {
                                    if (state.submitStatus.isSuccess) {
                                      SnackBar snackBar = SnackBar(
                                        content: Text(state
                                                .submitCeMappingEntity!
                                                .data[0]
                                                .message ??
                                            "Ce Atm Mapped"),
                                      );
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(snackBar);
                                    }
                                  }, builder: (context, state) {
                                    return ButtonWrapper(
                                        text: "Submit",
                                        // height: 40,
                                        buttonColor: state.isSubmitEnable
                                            ? const Color(0xFFFF0026)
                                            : const Color(0xFFD9D9D9),
                                        onTap: () {
                                          if (state.isSubmitEnable) {
                                            String selectedATMs =
                                                state.selectedAtmList.join(",");
                                            context.read<CeMappingBloc>().add(
                                                SubmitCeMappingEvent(
                                                    exitedCe: state
                                                            .selectedExitedCe ??
                                                        "",
                                                    mappingCe: state
                                                            .selectedMappingCe ??
                                                        "",
                                                    atmList: selectedATMs));
                                            context
                                                .read<CeMappingBloc>()
                                                .add(ClearCeMappingEvent());
                                            context
                                                .read<CeMappingBloc>()
                                                .add(LoadCEsEvent());
                                          }
                                        });
                                  }),
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }

  atmListDialog(
      {required BuildContext context,
      required List<CeMappingAtmListResponseModel> atmList,
      required List<String> defaultSelectedAtms,
      required Function(List<String>) onSubmit}) {
    List<String> selectedAtms = defaultSelectedAtms ?? [];
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(builder: (context, setState) {
        return AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "ATMs To Assign",
                style: TextStyleWrapper.textStyle600(fontSize: 16),
              ),
              GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset("assets/images/close_icon.svg")),
            ],
          ),
          contentPadding: EdgeInsets.all(10),
          content: Container(
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFB3B3B3)),
                borderRadius: const BorderRadius.all(Radius.circular(8))),
            child: Column(
              children: [
                Container(
                  width: 40.w,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: const BoxDecoration(
                      color: Color(0xFFD9D9D9),
                      border:
                          Border(bottom: BorderSide(color: Color(0xFFB3B3B3))),
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(8),
                          topLeft: Radius.circular(8))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        alignment: Alignment.center,
                        width: 7.w,
                        child: InkWell(
                          onTap: () {
                            if (selectedAtms.length == atmList.length) {
                              selectedAtms = [];
                            } else {
                              selectedAtms = [];
                              for (var atm in atmList) {
                                selectedAtms.add(atm.atmId);
                              }
                            }
                            setState(() {});
                          },
                          child: Text(
                            selectedAtms.length == atmList.length
                                ? "UnSelect All"
                                : "Select All",
                            style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFFFF0026),
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline),
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 11.w,
                        child: Text(
                          "ATM ID",
                          style: TextStyleWrapper.textStyle600(
                            fontSize: 14,
                            color: const Color(0xFF2D2D2D),
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 11.w,
                        child: Text(
                          "Bank Name",
                          style: TextStyleWrapper.textStyle600(
                            fontSize: 14,
                            color: const Color(0xFF2D2D2D),
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: 11.w,
                        child: Text(
                          "Site Name",
                          style: TextStyleWrapper.textStyle600(
                            fontSize: 14,
                            color: const Color(0xFF2D2D2D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 40.w,
                    child: ListView.builder(
                        itemCount: atmList.length,
                        itemBuilder: (context, index) {
                          CeMappingAtmListResponseModel atm = atmList[index];
                          bool isSelected = selectedAtms.isEmpty
                              ? false
                              : selectedAtms.contains(atm.atmId);
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: const BoxDecoration(
                                color: Color(0xFFFFFFFF),
                                border: Border(
                                    bottom:
                                        BorderSide(color: Color(0xFFD9D9D9)))),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    alignment: Alignment.center,
                                    width: 7.w,
                                    child: Checkbox(
                                      value: isSelected,
                                      activeColor: const Color(0xFFFF0026),
                                      onChanged: (value) {
                                        if (selectedAtms.isEmpty) {
                                          selectedAtms = [];
                                        }
                                        if (selectedAtms.isNotEmpty &&
                                            selectedAtms.contains(atm.atmId)) {
                                          selectedAtms.remove(atm.atmId);
                                          //context.read<CeMappingBloc>().add(SelectATMsEvent(atmId: atm.atmId,isAdded: false));
                                        } else {
                                          selectedAtms.add(atm.atmId);
                                          //context.read<CeMappingBloc>().add(SelectATMsEvent(atmId: atm.atmId,isAdded: true));
                                        }
                                        setState(() {});
                                      },
                                    )),
                                Container(
                                  alignment: Alignment.center,
                                  width: 11.w,
                                  child: Text(
                                    atm.atmId,
                                    style: TextStyleWrapper.textStyle600(
                                      fontSize: 14,
                                      color: const Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ),
                                Container(
                                  alignment: Alignment.center,
                                  width: 11.w,
                                  child: Text(
                                    atm.bankName,
                                    style: TextStyleWrapper.textStyle600(
                                      fontSize: 14,
                                      color: const Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ),
                                Container(
                                  alignment: Alignment.center,
                                  width: 11.w,
                                  child: Text(
                                    atm.siteName,
                                    style: TextStyleWrapper.textStyle600(
                                      fontSize: 14,
                                      color: const Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      "Selected ATMs:",
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 14,
                        color: const Color(0xFF2D2D2D),
                      ),
                    ),
                    Text(
                      " ${selectedAtms.length}",
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 14,
                        color: const Color(0xFFFF0026),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    OutlineButtonWrapper(
                        text: "Reset",
                        // height: 40,
                        isLoading: false,
                        onTap: () {
                          selectedAtms = [];
                          setState(() {});
                        }),
                    const SizedBox(
                      width: 10,
                    ),
                    ButtonWrapper(
                        text: "Submit",
                        // height: 40,
                        buttonColor: atmList.isNotEmpty
                            ? const Color(0xFFFF0026)
                            : const Color(0xFFD9D9D9),
                        onTap: () {
                          // if(selectedAtms.isNotEmpty)
                          // {
                          //   context.read<CeMappingBloc>().add(SaveSelectedAtmEvent(selectedAtm: selectedAtms));
                          //   Navigator.pop(context);
                          // }else{
                          //   const snackBar = SnackBar(
                          //     content: Text('Please Select ATMs'),
                          //   );
                          //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          // }

                          onSubmit(selectedAtms);
                        })
                  ],
                ),
              ],
            )
          ],
        );
      }),
    );
  }
}
