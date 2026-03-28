import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/ce_temp_mapping/data/models/ce_mapping_details_response.dart';
import 'package:percent_indicator/percent_indicator.dart';


class ATMMappingStatusCard extends StatelessWidget {
  final String dateRange = "25 Apr 2025 - 27 Apr 2025";
  final int mappedATMs = 0;
  final int totalATMs = 45;
  final CeTempMappingDetailsResponseModel ceMappingData;
  ATMMappingStatusCard({required this.ceMappingData});



  @override
  Widget build(BuildContext context) {
    double progress = totalATMs == 0 ? 0 : mappedATMs / totalATMs;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 16),
      height: 64,
      width: 458,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Left Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                "Date Range",
                style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerSecondary),
              ),
              Text(
                "${ceMappingData.startRange} - ${ceMappingData.endRange}",
                style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
              ),
            ],
          ),
          const Gap(16),
          Container(height: 46, width : 1, color: ColorWrapper.borderDefault),
          const Gap(8),
          Column(
            spacing: 4,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(
              "ATMs Mapped",
              style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerSecondary),
            ),
            Text(
              "${ceMappingData.mappedAtm}of ${ceMappingData.totalAtms}",
              style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
            ),
          ],),

          const Spacer(),
          CircularPercentIndicator(
            radius: 24.0,
            lineWidth: 6.0,
            percent: double.parse(ceMappingData.percentageMapped!.replaceAll('%', ''))/100,
            center: Text("${ceMappingData.percentageMapped}"),
            progressColor: Colors.red,
            backgroundColor: Colors.grey.shade300,
            circularStrokeCap: CircularStrokeCap.round,
          ),
        ],
      ),
    );
  }
}
