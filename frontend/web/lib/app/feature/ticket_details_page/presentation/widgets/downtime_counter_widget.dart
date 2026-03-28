import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';

class DowntimeCounterWidget extends StatefulWidget {
  final DateTime createdDate;
  const DowntimeCounterWidget({super.key, required this.createdDate});

  @override
  State<DowntimeCounterWidget> createState() => _DowntimeCounterWidgetState();
}

class _DowntimeCounterWidgetState extends State<DowntimeCounterWidget> {
  Timer? _timer;
  Duration _timeLeft = Duration.zero;

  @override
  void initState() {
    super.initState();
    _startCountdown(targetDate: widget.createdDate);
  }

  void _startCountdown({required DateTime targetDate}) {
    updateTimeLeft(targetDate: targetDate);
    _timer = Timer.periodic(const Duration(seconds: 1),
        (_) => updateTimeLeft(targetDate: targetDate));
  }

  void updateTimeLeft({required DateTime targetDate}) {
    final now = DateTime.now();
    final DateTime targetDate1 = DateTime(
        targetDate.year,
        targetDate.month,
        targetDate.day,
        targetDate.hour,
        targetDate.minute,
        targetDate.second); // yyyy, mm, dd, HH, mm, s
    final difference = now.difference(targetDate1);
    setState(() {
      _timeLeft = difference.isNegative ? Duration.zero : difference;
    });
    if (_timeLeft == Duration.zero) {
      _timer!.cancel();
    }
  }

  @override
  void dispose() {
    _timer!.cancel();
    super.dispose();
  }

  Widget _formatDuration(Duration duration) {
    if (duration == Duration.zero) {
      return const NoDataFoundWidget();
    }
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final days = duration.inDays;
    final hours = twoDigits(duration.inHours.remainder(24));
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return Row(
      children: [
        Text(
          days == 0 ? "00" : "$days",
          style: TextStyleWrapper.textStyle600(
              fontSize: 16, color: ColorWrapper.onLayerTertiary),
        ),
        Text(
          " days",
          style: TextStyleWrapper.textStyle400(
              fontSize: 16, color: ColorWrapper.onLayerTertiary),
        ),
        const Gap(8),
        Text(
          "$hours",
          style: TextStyleWrapper.textStyle600(
              fontSize: 16, color: ColorWrapper.onLayerDanger),
        ),
        Text(
          " hrs",
          style: TextStyleWrapper.textStyle400(
              fontSize: 16, color: ColorWrapper.onLayerTertiary),
        ),
        const Gap(8),
        Text(
          "$minutes",
          style: TextStyleWrapper.textStyle600(
              fontSize: 16, color: ColorWrapper.onLayerPrimary),
        ),
        Text(
          " mins",
          style: TextStyleWrapper.textStyle400(
              fontSize: 16, color: ColorWrapper.onLayerTertiary),
        ),
        const Gap(8),
        Text(
          "$seconds",
          style: TextStyleWrapper.textStyle600(
              fontSize: 16, color: ColorWrapper.onLayerPrimary),
        ),
        Text(
          " secs",
          style: TextStyleWrapper.textStyle400(
              fontSize: 16, color: ColorWrapper.onLayerTertiary),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return _formatDuration(_timeLeft);
  }
}
