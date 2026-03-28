import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/core/app_bloc_builder.dart';
import 'package:monitoring/features/home/presentation/manager/controller_details/controller_details_bloc.dart';
import 'package:monitoring/features/home/presentation/widgets/date_range_picker_widget.dart';
import 'package:monitoring/features/home/presentation/widgets/last_updated_widget.dart';
import 'package:monitoring/features/home/presentation/widgets/table_child_item.dart';
import 'package:monitoring/features/home/presentation/widgets/table_header_item.dart';
import 'package:monitoring/features/login/presentation/bloc/login_bloc.dart';
import 'package:monitoring/features/login/presentation/bloc/login_state.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';
import 'package:monitoring/widgets/small_circular_loaders.dart';

class ApiDetailsScreen extends StatefulWidget {
  final String userName;
  final String controllerName;

  const ApiDetailsScreen(
      {super.key, required this.controllerName, required this.userName});

  @override
  State<ApiDetailsScreen> createState() => _ApiDetailsScreenState();
}

class _ApiDetailsScreenState extends State<ApiDetailsScreen> {
  var bloc = ControllerDetailsBloc(controllerDetailsUseCase: sl());

  // var scrollController = ScrollController();

  @override
  void initState() {
    bloc.add(GetControllerDetailsEvent(
        controllerName: widget.controllerName, userName: widget.userName));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => bloc,
      child: AppScaffold(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child:
                AppBlocBuilder<ControllerDetailsBloc, ControllerDetailsState>(
              bloc: bloc,
              onSuccess: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const LastUpdatedWidget(),
                    Row(
                      children: [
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
                        const Gap(8),
                        Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(text: "User Name: "),
                              TextSpan(text: widget.userName)
                            ],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                    const Gap(20),
                    AppDateRangePickerWidget(
                      fromDate: TableFilter.fromDate,
                      toDate: TableFilter.toDate,
                      onPressed: () {
                        bloc.add(GetControllerDetailsEvent(
                            controllerName: widget.controllerName,
                            userName: widget.userName));
                      },
                    ),
                    const Gap(50),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Container(
                        constraints: BoxConstraints(maxWidth: 1580),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white),
                        child: Column(
                          children: [
                            const SizedBox(
                              // width: 1600,
                              child: Row(
                                children: [
                                  TableHeaderItem(title: 'Sr.No', width: 100),
                                  TableHeaderItem(
                                      title: 'User Name', width: 150),
                                  TableHeaderItem(
                                      title: 'Controller Name', width: 200),
                                  TableHeaderItem(
                                      title: 'Class Name', width: 180),
                                  TableHeaderItem(
                                      title: 'Method Name', width: 180),
                                  TableHeaderItem(
                                      title: 'Status Code', width: 120),
                                  TableHeaderItem(
                                      title: 'Time Taken (in Sec)', width: 100),
                                  TableHeaderItem(
                                      title: 'Date Of Insertion', width: 150),
                                  TableHeaderItem(title: 'Request', width: 200),
                                  TableHeaderItem(
                                      title: 'Response', width: 200),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 1580,
                              height: 500,
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: state.apiModelList.length,
                                  itemBuilder: (context, index) {
                                    return SizedBox(
                                      width: 1580,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          TableChildItem(
                                              value: state
                                                  .apiModelList[index].srno
                                                  .toString(),
                                              width: 100),
                                          TableChildItem(
                                              value: state
                                                  .apiModelList[index].userName,
                                              width: 150),
                                          TableChildItem(
                                              value: state.apiModelList[index]
                                                  .controllerName,
                                              width: 200),
                                          TableChildItem(
                                              value: state.apiModelList[index]
                                                  .className,
                                              width: 180),
                                          TableChildItem(
                                              value: state.apiModelList[index]
                                                  .methodName,
                                              width: 180),
                                          TableChildItem(
                                              value: state.apiModelList[index]
                                                  .statusCode
                                                  .toString(),
                                              width: 120),
                                          TableChildItem(
                                              value: state.apiModelList[index]
                                                  .timeTaken.trimDouble,
                                              width: 100),
                                          TableChildItem(
                                              value: state.apiModelList[index]
                                                  .dateOfInsertion.formatTime,
                                              width: 150),
                                          TableChildItem(
                                              value: state
                                                  .apiModelList[index].request,
                                              width: 200),
                                          TableChildItem(
                                              value: state
                                                  .apiModelList[index].response,
                                              width: 200),
                                        ],
                                      ),
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
