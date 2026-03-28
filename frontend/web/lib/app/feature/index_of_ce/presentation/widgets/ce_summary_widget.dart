import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce_summary.dart';

class CESummaryCard extends StatelessWidget {
  final CESummary data;
  const CESummaryCard({super.key, required this.data});

  TextStyle get _sectionHeading => TextStyleWrapper.textStyle600(
        fontSize: 16,
        letterSpacing: -0.23,
      );

  TextStyle get _labelHeading => TextStyleWrapper.textStyle400(
        fontSize: 15,
        letterSpacing: -0.23,
        color: ColorWrapper.onLayerTertiary,
      );

  TextStyle get _label => TextStyleWrapper.textStyle400(fontSize: 15, letterSpacing: -0.23, color: ColorWrapper.onLayerPrimary);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 169.px,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorWrapper.borderColor),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Personal Details Section
          Expanded(
            child: _buildSection(
              title: 'Personal Details',
              items: [
                _buildLabelValueForColOne('Channel Executives Name', data.userDisplayName),
                Gap(8.px),
                _buildLabelValueForColOne('Date of Birth', data.dateOfBirth),
                Gap(8.px),
                _buildLabelValueForColOne('Mobile Number', data.mobileNo),
              ],
            ),
          ),

          // Vertical Divider
          Container(
            width: 1,
            height: double.infinity,
            color: ColorWrapper.borderColor,
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),

          // Base Address Section
          Expanded(
            child: _buildSection(
              title: 'Base Address',
              items: [
                SizedBox(
                  width: 238.px,
                  child: Text(
                    data.postalAddress,
                    style: _label,
                    maxLines: null,
                    overflow: TextOverflow.visible,
                  ),
                ),

                // Coordinates
                // Text(
                //   '${data.latitude ?? "20.1234"}° N, ${data.longitude ?? "71.7890"}° E',
                //   style: _label.copyWith(color: Colors.blue[600]),
                // ),

                // Map placeholder - you can replace this with actual map widget
                // Container(
                //   height: 60,
                //   decoration: BoxDecoration(
                //     color: Colors.grey[200],
                //     borderRadius: BorderRadius.circular(4),
                //   ),
                //   child: const Center(
                //     child: Icon(Icons.map, color: Colors.grey),
                //   ),
                // ),
              ],
            ),
          ),

          // Vertical Divider
          Container(
            width: 1,
            height: double.infinity,
            color: const Color(0xFFE8E8E8),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),

          // Official Details Section
          Expanded(
            child: _buildSection(
              title: 'Official Details',
              items: [
                _buildLabelValueForColTwo('Employee ID', data.employeeCode),
                Gap(8.px),
                _buildLabelValueForColTwo('Circle/Area', data.circleArea),
                Gap(8.px),
                _buildLabelValueForColTwo('Email ID', data.userEmail),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> items}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: _sectionHeading),
        const SizedBox(height: 12),
        ...items,
      ],
    );
  }

  Widget _buildLabelValueForColOne(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 167.px, child: Text(label, style: _labelHeading)),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: " : ", style: _labelHeading),
              TextSpan(text: " $value", style: _label),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLabelValueForColTwo(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 100.px, child: Text(label, style: _labelHeading)),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: " : ", style: _labelHeading),
              TextSpan(text: " $value", style: _label),
            ],
          ),
        ),
      ],
    );
  }
}
