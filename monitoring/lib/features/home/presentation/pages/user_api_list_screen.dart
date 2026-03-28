import 'package:data_table_2/data_table_2.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/core/app_bloc_builder.dart';
import 'package:monitoring/features/home/presentation/manager/controller_list/controller_list_bloc.dart';
import 'package:monitoring/features/home/presentation/widgets/data_table_widgets.dart';
import 'package:monitoring/features/home/presentation/widgets/date_range_picker_widget.dart';
import 'package:monitoring/features/home/presentation/widgets/last_updated_widget.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';
import 'package:monitoring/widgets/small_circular_loaders.dart';

class UserApiListScreen extends StatefulWidget {
  final String controllerName;
  const UserApiListScreen({super.key, required this.controllerName});

  @override
  State<UserApiListScreen> createState() => _UserApiListScreenState();
}

class _UserApiListScreenState extends State<UserApiListScreen> {
  var bloc =
      ControllerListBloc(allApiListUseCase: sl(), controllerListUseCase: sl());

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => bloc,
      child: AppScaffold(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: AppBlocBuilder<ControllerListBloc, ControllerListState>(
            bloc: bloc..add(GetControllerListEvent(widget.controllerName)),
            onSuccess: (context, state) {
              if (state.status case BlocStatus.initial || BlocStatus.loading) {
                return const Center(
                  child: SmallCircularLoader(),
                );
              }
              if (state.status == BlocStatus.success) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const LastUpdatedWidget(),
                    Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(text: "Api Endpoint: "),
                          TextSpan(text: widget.controllerName)
                        ],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                    const Gap(20),
                    AppDateRangePickerWidget(
                      fromDate: TableFilter.fromDate,
                      toDate: TableFilter.toDate,
                      onPressed: () {
                        bloc.add(GetControllerListEvent(widget.controllerName));
                      },
                    ),
                    const Gap(10),
                    Expanded(
                      child: Center(
                        child: DataTable2(
                          minWidth: 1000,
                          columnSpacing: 12,
                          horizontalMargin: 12,
                          smRatio: 0.75,
                          lmRatio: 1.5,
                          border: TableBorder.all(color: Colors.black),
                          columns: const [
                            DataColumn(label: DataColumnValue('Sr.No')),
                            DataColumn(label: DataColumnValue('User Name')),
                            DataColumn(label: DataColumnValue('Count')),
                            DataColumn(
                                label: DataColumnValue('Average (in Sec)')),
                            DataColumn(
                                label: DataColumnValue('Max Time (in Sec)')),
                          ],
                          rows: List.generate(
                            state.controllerModelList.length,
                            (index) => DataRow(cells: [
                              DataCell(DataCellValue((index + 1).toString())),
                              DataCell(
                                DataCellValue(
                                  state.controllerModelList[index].userName,
                                  disableTap: true,
                                ),
                                onTap: () => context.go(
                                  ScreenPaths.apiDetails(
                                      userName: state
                                          .controllerModelList[index].userName,
                                      controllerName: widget.controllerName),
                                ),
                              ),
                              DataCell(DataCellValue(
                                  state.controllerModelList[index].callCount)),
                              DataCell(DataCellValue(state
                                  .controllerModelList[index]
                                  .avgTimeTaken
                                  .trimDouble)),
                              DataCell(DataCellValue(state
                                  .controllerModelList[index]
                                  .maxTimeTaken
                                  .trimDouble)),
                            ]),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }

              return const Center(
                child: Text("Error Data not found"),
              );
            },
          ),
        ),
      ),
    );
  }
}
