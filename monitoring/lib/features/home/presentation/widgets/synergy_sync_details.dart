import 'package:monitoring/core/app_bloc_builder.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/presentation/manager/db_sync/db_sync_bloc.dart';
import 'package:monitoring/features/home/presentation/widgets/decorated_container.dart';

class SynergySyncDetails extends StatelessWidget {
  const SynergySyncDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      child: AppBlocBuilder<DbSyncBloc, DbSyncState>(
        onSuccess: (context, state) {
          return Column(
            children: [
              // Title
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text("Open Ticket Details",
                    style: $styles.text.bodyBold.copyWith(fontSize: 18)
                    // TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
              ),

              const Gap(10),

              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    _ItemRow(
                        label: 'Synergy Sync',
                        value: state.dbSyncModel!.ops360InsertTime),
                    _ItemRow(
                        label: 'Ops360 process',
                        value: state.dbSyncModel!.ops360DateProcessTime),
                    _ItemRow(
                        label: 'Latest Ticket Open',
                        value: state.dbSyncModel!.synergyOpenTime),
                    _ItemRow(
                        label: 'Latest Ticket Closure',
                        value: state.dbSyncModel!.synergyCloseTime),
                    _ItemRow(
                        label: 'CRM Latest Time',
                        value: state.dbSyncModel!.crmLatestTime),
                    _ItemRow(
                        label: 'DFS Latest Time',
                        value: state.dbSyncModel!.dfsLatestTime),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  final String label;
  final String value;

  const _ItemRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    if (value == 'N/A') return const SizedBox.shrink();

    if (context.widthPx > 630 && context.widthPx < 1000) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Column(
          // spacing: $styles.insets.sm,
          children: [
            SelectableText(
              "$label: ",
              style: $styles.text.bodySmallBold,
            ),
            SelectableText(
              value,
              // overflow: TextOverflow.visible,
              style: $styles.text.bodySmall,
              maxLines: 1,
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        // spacing: $styles.insets.lg,
        children: [
          Expanded(
            child: SelectableText(
              "$label: ",
              style: $styles.text.bodySmallBold,
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              showCursor: true,

              // scrollPhysics: NeverScrollableScrollPhysics(),
              // overflow: TextOverflow.visible,
              style: $styles.text.bodySmall,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
