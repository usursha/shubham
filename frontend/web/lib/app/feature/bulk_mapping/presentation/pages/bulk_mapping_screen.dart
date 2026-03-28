import 'package:auto_route/annotations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/core/boot_up/injection_container.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/bloc/bulk_mapping_bloc.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/widgets/bulk_ce_map_table.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/widgets/ce_data_tile_widget.dart';

@RoutePage()
class BulkMappingScreen extends StatefulWidget {
  final String userName;
  const BulkMappingScreen({super.key, @queryParam this.userName = ''});

  @override
  State<BulkMappingScreen> createState() => _BulkMappingScreenState();
}

class _BulkMappingScreenState extends State<BulkMappingScreen> {
  late BulkMappingBloc bulkMappingBloc;

  @override
  void initState() {
    bulkMappingBloc = BulkMappingBloc(
        bmAllCeUserListUc: serviceLocator(),
        bmGetUnMappedAtmsUc: serviceLocator(),
        bmGetAtmsDistanceUc: serviceLocator(),
        bmAssignAtmsUc: serviceLocator(),
        bmExitedCeDetailsListUc: serviceLocator(),
        bmFilterDataUc: serviceLocator());
    print("Exited Ce userName: ${widget.userName}, is debug mode $kDebugMode");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => bulkMappingBloc
        ..add(BMGetExitedCeListEvent(widget.userName))
        ..add(BMGetAllCeUsersEvent(widget.userName))
        ..add(BMGetUnMappedAtmsEvent(widget.userName))
        ..add(BMGetFilterDataEvent(widget.userName)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 24, 44, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Temporary Channel Executive mapping",
              style: TextStyleWrapper.textStyle600(fontSize: 20, color: ColorWrapper.onLayerPrimary),
            ),
            const Gap(4),
            Text(
              "Assign a channel executive to selected ATMs from the list.",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerSecondary),
            ),
            const Gap(24),
            Text(
              "Temporary Mapping change for:",
              style: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.onLayerPrimary),
            ),
            const Gap(8),
            const CeDataTileWidget(),
            Gap(16),
            const BulkCeMapTable(),
          ],
        ),
      ),
    );
  }
}
