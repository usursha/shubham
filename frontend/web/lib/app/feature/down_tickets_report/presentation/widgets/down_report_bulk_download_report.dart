import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/down_tickets_report/presentation/bloc/bloc/down_tickets_report_bloc.dart';
import 'package:universal_html/html.dart' as html;

class DownReportBulkDownloadReport extends StatefulWidget {
  const DownReportBulkDownloadReport({super.key});

  @override
  State<DownReportBulkDownloadReport> createState() =>
      _DownReportBulkDownloadReportState();
}

class _DownReportBulkDownloadReportState
    extends State<DownReportBulkDownloadReport> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DownTicketsReportBloc, DownTicketsReportState>(
      builder: (context, state) {
        return Container(
          width: 100.w,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16.px),
              Text(
                "Your bulk report has been generated for download",
                style: TextStyleWrapper.textStyle600(
                  fontSize: 20,
                  color: ColorWrapper.onLayerPrimary,
                ),
              ),
              const Gap(4),
              Text(
                "Share the document by copying the web address below..",
                style: TextStyleWrapper.textStyle400(
                  fontSize: 15,
                  color: ColorWrapper.onLayerSecondary,
                ),
              ),
              const Gap(16),
              Text(
                "Select Format",
                style: TextStyleWrapper.textStyle400(
                  fontSize: 15,
                  color: ColorWrapper.onLayerSecondary,
                ),
              ),
              const Gap(8),
              Row(
                children: [
                  _buildFormatOption("XLSX", ReportType.excel, context),
                  const Gap(16),
                  _buildFormatOption("CSV", ReportType.csv, context),
                ],
              ),
              const Gap(16),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: ColorWrapper.borderDefault),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 16),
                              child: Text(
                                state.exportFile ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyleWrapper.textStyle600(
                                  color: ColorWrapper.onLayerPrimary,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Clipboard.setData(
                                  ClipboardData(text: state.exportFile ?? ''));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Copied to clipboard')),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(
                                "assets/images/copy_icon.svg",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(16),
                  ButtonWrapper(
                    text: "Download",
                    onTap: () {
                      if (state.exportFile == null ||
                          state.exportFile!.isEmpty) {
                        ToastMessage.toastMessage(
                          context: context,
                          toastWrapperType: ToastWrapperType.danger,
                          toastPosition: ToastPosition.top,
                          title: "Alert",
                          subTitle: "No Data Found",
                          action: () => Navigator.pop(context),
                        );
                      } else {
                        openDownloadLink(state.exportFile!);
                      }
                    },
                  ),
                ],
              ),
              const Gap(16),
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: ColorWrapper.hitachiRed),
                  ),
                ),
                child: Text(
                  "Preview link in a new tab",
                  style: TextStyleWrapper.textStyle600(
                    color: ColorWrapper.hitachiRed,
                    fontSize: 14,
                  ),
                ),
              ),
              const Gap(16),
            ],
          ),
        );
      },
    );
  }

  void openDownloadLink(String url) {
    html.AnchorElement anchor = html.AnchorElement(href: url)
      ..target = 'blank'
      ..download = url.split('/').last; // sets filename for download
    anchor.click();
  }

  Widget _buildFormatOption(
      String label, ReportType reportType, BuildContext context) {
    final isSelected =
        reportType == context.read<DownTicketsReportBloc>().state.reportType;
    return InkWell(
      onTap: () {
        context
            .read<DownTicketsReportBloc>()
            .add(DownTicketsReportEvent.exportReport(reportType));
      },
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: isSelected
                ? ColorWrapper.hitachiRed
                : ColorWrapper.onLayerTertiary,
          ),
          const Gap(4),
          Text(
            label,
            style: isSelected
                ? TextStyleWrapper.textStyle600(
                    fontSize: 15, color: ColorWrapper.onLayerPrimary)
                : TextStyleWrapper.textStyle400(
                    fontSize: 15, color: ColorWrapper.onLayerTertiary),
          ),
        ],
      ),
    );
  }
}
