import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/widgets/table_header_item.dart';

class DataTableHeaderWidget extends StatelessWidget {
  const DataTableHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 2040,
      child: Row(
        children: [
          TableHeaderItem(title: 'ATM ID', width: 150),
          TableHeaderItem(title: 'Bank', width: 150),
          TableHeaderItem(
            title: 'Grade',
            width: 100,
            textAlign: TextAlign.center,
          ),
          TableHeaderItem(title: 'Address', width: 200),
          TableHeaderItem(title: 'Machine\nStatus', width: 120),
          TableHeaderItem(title: 'Open Tickets', width: 120),
          TableHeaderItem(title: 'Uptime\nStatus', width: 120),
          TableHeaderItem(title: 'MTD\nUptime', width: 120),
          TableHeaderItem(title: 'MTD Txn.\nPerformance', width: 120),
          TableHeaderItem(title: 'Uptime\nTrend', width: 120),
          TableHeaderItem(title: 'Transaction\nTrend', width: 120),
          TableHeaderItem(title: 'Name of\nChannel Executive', width: 200),
          TableHeaderItem(title: 'Name of Secondary\nChannel Executive', width: 200),
          TableHeaderItem(title: 'Last Visited On', width: 200),

          ///
          ///
          ///
          ///
          ///
          ///
          ///
          // TableHeaderItem(title: 'Error\nCategory', width: 120),
          // TableHeaderItem(title: 'Ownership', width: 120),
          // TableHeaderItem(title: 'Ticket\nAging', width: 120),
          // TableHeaderItem(title: '', width: 120),
        ],
      ),
    );
  }
}
