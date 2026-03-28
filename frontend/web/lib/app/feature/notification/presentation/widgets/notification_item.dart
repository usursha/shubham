import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/core/utils/values.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:ops360/app/feature/notification/domain/entities/cm_notification.dart';

class NotificationCard extends StatelessWidget {
  final CMNotification notification;
  final VoidCallback? onTap;

  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: ColorWrapper.whiteColor),
          borderRadius: const BorderRadius.all(Radius.circular(ValueWrapper.controlRadius))),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 8),
            _buildContent(),
            if (notification.type == NotificationType.ticket) ...[
              const SizedBox(height: 8),
              _buildTicketDetails(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        _buildTypeIcon(),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notification.title,
                style: TextStyleWrapper.textStyle600(
                  fontSize: 14,
                  color: ColorWrapper.onLayerPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                // _formatDate(notification.createdAt),
                DateFormat('d MMM yyyy, hh:mm a').format(notification.createdAt),
                style: TextStyleWrapper.textStyle400(
                  fontSize: 12,
                  color: ColorWrapper.onLayerTertiary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTypeIcon() {
    Color backgroundColor;
    String icon;
    Color iconColor;

    switch (notification.type) {
      case NotificationType.ticket:
        backgroundColor = const Color(0xFFF8E8FD);
        icon = "assets/images/ticket_circular_icon.svg";
        iconColor = const Color(0xFF9B00FA);
        break;
      case NotificationType.announcement:
        backgroundColor = const Color(0xFFE4E7F9);
        icon = "assets/images/announcement_circular_icon.svg";
        iconColor = const Color(0xFF004596);
        break;
      default:
        backgroundColor = const Color(0xFF4A90E2);
        icon = "assets/images/bell_filled.svg";
        iconColor = Colors.white;
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor,
      ),
      child: SvgPicture.asset(
        icon,
        // color: iconColor,
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (notification.createdBy != null) ...[
              Expanded(
                flex: 1,
                child: Row(
                  children: [
                    Text(
                      'Requested by : ',
                      style: TextStyleWrapper.textStyle400(
                        fontSize: 14,
                        color: ColorWrapper.onLayerTertiary,
                      ),
                    ),
                    Text(
                      notification.createdBy!,
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 14,
                        color: ColorWrapper.onLayerPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
            ],
            if (notification.bankName != null) ...[
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Text(
                      'Bank',
                      style: TextStyleWrapper.textStyle400(
                        fontSize: 14,
                        color: ColorWrapper.onLayerTertiary,
                      ),
                    ),
                    const SizedBox(width: 40),
                    Text(
                      ': ',
                      style: TextStyleWrapper.textStyle400(
                        fontSize: 14,
                        color: ColorWrapper.onLayerTertiary,
                      ),
                    ),
                    Text(
                      notification.bankName!,
                      style: TextStyleWrapper.textStyle600(
                        fontSize: 14,
                        color: ColorWrapper.onLayerPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        if (notification.description != null) ...[
          if (notification.createdBy != null && notification.bankName != null)
            const SizedBox(
              height: 4,
            ),
          Text(
            notification.description!,
            style: TextStyleWrapper.textStyle400(
              fontSize: 14,
              color: ColorWrapper.onLayerSecondary,
            ),
          ),
          const SizedBox(height: 4),
        ],
        if (notification.type == NotificationType.ticket && notification.checkerName != null) ...[
          Row(
            children: [
              Text(
                'Approved',
                style: TextStyleWrapper.textStyle600(
                  fontSize: 14,
                  color: ColorWrapper.onLayerSuccess,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'by',
                style: TextStyleWrapper.textStyle400(
                  fontSize: 14,
                  color: ColorWrapper.onLayerTertiary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                notification.checkerName!,
                style: TextStyleWrapper.textStyle400(
                  fontSize: 14,
                  color: ColorWrapper.onLayerTertiary,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildTicketDetails() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: ColorWrapper.layerLevel0),
      child: Row(
        children: [
          Container(
            decoration: const BoxDecoration(border: Border(right: BorderSide(color: ColorWrapper.borderDefault))),
            width: 20.w,
            child: Row(
              children: [
                SvgPicture.asset("assets/images/site_icon.svg"),
                const Gap(4),
                Text(
                  'NA',
                  style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                ),
              ],
            ),
          ),
          const Gap(8),
          Container(
            decoration: const BoxDecoration(border: Border(right: BorderSide(color: ColorWrapper.borderDefault))),
            width: 20.w,
            child: Row(
              children: [
                SvgPicture.asset("assets/images/atm_icon.svg"),
                const Gap(4),
                Text(
                  notification.atmCode ?? "",
                  style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                ),
              ],
            ),
          ),
          const Gap(8),
          SizedBox(
            width: 50.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(2),
                  child: SvgPicture.asset("assets/images/map_icon.svg"),
                ),
                const Gap(4),
                Flexible(
                  child: Text(
                    notification.address ?? "",
                    maxLines: 5,
                    style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.onLayerPrimary),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required String icon,
    required String text,
  }) {
    return Expanded(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: TextStyleWrapper.textStyle600(
                fontSize: 14,
                color: ColorWrapper.onLayerTertiary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      final hour = dateTime.hour;
      final minute = dateTime.minute.toString().padLeft(2, '0');
      final amPm = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:$minute $amPm';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}';
    }
  }
}
