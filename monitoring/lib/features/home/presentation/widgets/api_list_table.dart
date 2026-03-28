import 'package:data_table_2/data_table_2.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/core/app_bloc_builder.dart';
import 'package:monitoring/features/home/presentation/manager/controller_list/controller_list_bloc.dart';
import 'package:monitoring/features/home/presentation/widgets/data_table_widgets.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';
import 'package:monitoring/widgets/small_circular_loaders.dart';

class ApiListTable extends StatelessWidget {
  const ApiListTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: AppBlocBuilder<ControllerListBloc, ControllerListState>(
        // bloc: context.read<ControllerListBloc>()..add(),
        onSuccess: (context, state) {
          if (state.status case BlocStatus.initial || BlocStatus.loading) {
            return const Center(
              child: SmallCircularLoader(),
            );
          }

          if (state.status == BlocStatus.success) {
            return DataTable2(
              minWidth: 600,
              border: TableBorder.all(color: Colors.black),
              columns: const [
                DataColumn(label: DataColumnValue('Sr.No')),
                DataColumn(label: DataColumnValue('Api Endpoint')),
                DataColumn(label: DataColumnValue('Count')),
                DataColumn(label: DataColumnValue('Average (in Sec)')),
                DataColumn(label: DataColumnValue('Max Time (in Sec)')),
              ],
              rows: List.generate(
                state.controllerModelList.length,
                (index) => DataRow(cells: [
                  DataCell(DataCellValue((index + 1).toString())),
                  DataCell(
                    DataCellValue(
                      state.controllerModelList[index].controllerName,
                      disableTap: true,
                    ),
                    onTap: () => context.go(
                      ScreenPaths.userApiList(
                          controllerName:
                              state.controllerModelList[index].controllerName),
                    ),
                  ),
                  DataCell(DataCellValue(
                      state.controllerModelList[index].callCount)),
                  DataCell(DataCellValue(state
                      .controllerModelList[index].avgTimeTaken.trimDouble)),
                  DataCell(DataCellValue(state
                      .controllerModelList[index].maxTimeTaken.trimDouble)),
                ]),
              ),
            );
          }

          return const Center(
            child: Text("Error Data not found"),
          );
        },
      ),
    );
  }
}
