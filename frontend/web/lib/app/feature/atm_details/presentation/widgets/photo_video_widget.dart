import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';

class PhotoVideoWidget extends StatelessWidget {
  const PhotoVideoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AtmDetailsBloc, AtmDetailsState>(builder: (context, state) {
      if (state.photoVideoStatus.isLoading) {
        return const SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader()));
      }

      if (state.photoVideoStatus.isError) {
        return SizedBox(height: 100, child: Center(child: Text(state.errorMsg)));
      }

      if (state.photoVideoStatus.isSuccess) {
        return state.photoVideoResponseModel != null
            ? SizedBox(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(8)),
                          border: Border.all(color: const Color(0xFFD9D9D9)),
                          color: Colors.white),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(Radius.circular(8)),
                                    border: Border.all(color: const Color(0xFFD9D9D9))),
                                child: Image.memory(
                                  base64Decode(state.photoVideoResponseModel!.document),
                                  width: 400,
                                  height: 270,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        backgroundColor: Colors.white,
                                        contentPadding: EdgeInsets.zero,
                                        scrollable: true,
                                        content: Container(
                                          margin: const EdgeInsets.only(top: 10),
                                          height: 400,
                                          width: 700,
                                          child: Image.memory(
                                            base64Decode(state.photoVideoResponseModel!.document),
                                            width: 700,
                                            height: 400,
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Container(
                                  height: 37,
                                  decoration: BoxDecoration(
                                      color: const Color(0xFFF2F2F2),
                                      border: Border.all(color: const Color(0xFFD9D9D9)),
                                      borderRadius: const BorderRadius.all(Radius.circular(4))),
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  margin: const EdgeInsets.all(8),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset("assets/images/large_image.svg"),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Text(
                                        "View",
                                        style:
                                            TextStyleWrapper.textStyle600(fontSize: 16, color: const Color(0xFFFF0026)),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 16,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 190,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Error",
                                      style:
                                          TextStyleWrapper.textStyle400(fontSize: 15, color: const Color(0xFF737373)),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      state.photoVideoResponseModel!.error,
                                      style:
                                          TextStyleWrapper.textStyle700(fontSize: 22, color: const Color(0xFF2D2D2D)),
                                    ),
                                    const SizedBox(
                                      height: 24,
                                    ),
                                    Text(
                                      "Remark",
                                      style:
                                          TextStyleWrapper.textStyle400(fontSize: 15, color: const Color(0xFF737373)),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      state.photoVideoResponseModel!.remark,
                                      style:
                                          TextStyleWrapper.textStyle400(fontSize: 17, color: const Color(0xFF2D2D2D)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 192,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Ticket No.",
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 15, color: const Color(0xFF737373)),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          state.photoVideoResponseModel!.ticketNumber,
                                          maxLines: 2,
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 17, color: const Color(0xFF2D2D2D)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 24,
                                  ),
                                  SizedBox(
                                    width: 192,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Date",
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 15, color: const Color(0xFF737373)),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          state.photoVideoResponseModel!.createdDate,
                                          maxLines: 2,
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 17, color: const Color(0xFF2D2D2D)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 24,
                                  ),
                                  SizedBox(
                                    width: 192,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Time",
                                          style: TextStyleWrapper.textStyle400(
                                              fontSize: 15, color: const Color(0xFF737373)),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Text(
                                          state.photoVideoResponseModel!.createdTime,
                                          maxLines: 2,
                                          style: TextStyleWrapper.textStyle600(
                                              fontSize: 17, color: const Color(0xFF2D2D2D)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Text(
                      "Previous Photos",
                      style: TextStyleWrapper.textStyle600(fontSize: 17, color: const Color(0xFF2D2D2D)),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            context.read<AtmDetailsBloc>().add(SortActionEvent(enableSort: !state.enableSort));
                          },
                          child: Container(
                            height: 37,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: const Color(0xFFD9D9D9)),
                                borderRadius: const BorderRadius.all(Radius.circular(8))),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                            child: Row(
                              children: [
                                SvgPicture.asset("assets/images/sort.svg"),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "Sort by",
                                  style: TextStyleWrapper.textStyle600(fontSize: 16, color: const Color(0xFF2D2D2D)),
                                )
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Container(
                          height: 37,
                          width: 270,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: const Color(0xFFD9D9D9)),
                              borderRadius: const BorderRadius.all(Radius.circular(8))),
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                          child: TextField(
                            controller: state.searchController,
                            onSubmitted: (value) {
                              context.read<AtmDetailsBloc>().add(SearchPhotoVideoEvent(searchTerm: value.trim()));
                            },
                            textAlign: TextAlign.start,
                            onChanged: (value) {
                              context.read<AtmDetailsBloc>().add(SearchPhotoVideoEvent(searchTerm: value.trim()));
                            },
                            style: TextStyleWrapper.textStyle400(color: const Color(0xFF2D2D2D), fontSize: 16),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              isDense: true,
                              hintText: "Search by Ticket Number",
                              prefixIcon: SvgPicture.asset(
                                "assets/images/search.svg",
                                width: 16,
                                height: 16,
                              ),
                              hintStyle: TextStyleWrapper.textStyle400(color: const Color(0xFF737373), fontSize: 16),
                              disabledBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                            ),
                          ),
                        )
                      ],
                    ),
                    state.enableSort
                        ? Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    context.read<AtmDetailsBloc>().add(SortListActionEvent(isNewest: true));
                                  },
                                  child: Container(
                                    height: 37,
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    decoration: BoxDecoration(
                                        color: state.isNewest ? const Color(0xFFFF0026) : Colors.white,
                                        border: Border.all(color: const Color(0xFFD9D9D9)),
                                        borderRadius: const BorderRadius.all(Radius.circular(8))),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "Newest",
                                      style: TextStyleWrapper.textStyle600(
                                          fontSize: 17, color: state.isNewest ? Colors.white : const Color(0xFF2D2D2D)),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                InkWell(
                                  onTap: () {
                                    context.read<AtmDetailsBloc>().add(SortListActionEvent(isNewest: false));
                                  },
                                  child: Container(
                                    height: 37,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                    decoration: BoxDecoration(
                                        color: !state.isNewest ? const Color(0xFFFF0026) : Colors.white,
                                        border: Border.all(color: const Color(0xFFD9D9D9)),
                                        borderRadius: const BorderRadius.all(Radius.circular(8))),
                                    child: Text(
                                      "Oldest",
                                      style: TextStyleWrapper.textStyle600(
                                          fontSize: 17,
                                          color: !state.isNewest ? Colors.white : const Color(0xFF2D2D2D)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox(),
                    const SizedBox(
                      height: 10,
                    ),
                    state.searchStatus.isLoading
                        ? const LinearProgressIndicator(
                            color: ColorWrapper.toastAccentTextColor,
                          )
                        : const SizedBox(),
                    const SizedBox(
                      height: 10,
                    ),
                    state.filterPhotoVideoEntity!.photoVideoList.isEmpty
                        ? const NoDataFoundWidget()
                        : Wrap(
                            crossAxisAlignment: WrapCrossAlignment.start,
                            children: state.filterPhotoVideoEntity!.photoVideoList.map((item) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 16, right: 20),
                                child: InkWell(
                                  onTap: () {
                                    context.read<AtmDetailsBloc>().add(UpdatePhotoIndexEvent(
                                        selectedIndex: state.filterPhotoVideoEntity!.photoVideoList.indexOf(item),
                                        photoVideoResponseModel: item));
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                                        border: state.selectedPhotoIndex != null &&
                                                state.selectedPhotoIndex ==
                                                    state.filterPhotoVideoEntity!.photoVideoList.indexOf(item)
                                            ? Border.all(color: const Color(0xFFFF0026), width: 2)
                                            : Border.all(color: const Color(0xFFD9D9D9)),
                                        color: Colors.white),
                                    padding: const EdgeInsets.all(8),
                                    width: 192,
                                    height: 180,
                                    child: Column(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                              borderRadius: const BorderRadius.all(Radius.circular(8)),
                                              border: Border.all(color: const Color(0xFFD9D9D9))),
                                          child: Image.memory(
                                            base64Decode(item.document),
                                            width: 176,
                                            height: 100,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Ticket No.",
                                              maxLines: 2,
                                              style: TextStyleWrapper.textStyle400(
                                                  fontSize: 14, color: const Color(0xFF737373)),
                                            ),
                                            Flexible(
                                              child: Text(
                                                item.ticketNumber,
                                                maxLines: 2,
                                                style: TextStyleWrapper.textStyle600(
                                                    fontSize: 14, color: const Color(0xFF2D2D2D)),
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                  ],
                ),
              )
            : const NoDataFoundWidget();
      }
      return const SizedBox();
    });
  }
}
