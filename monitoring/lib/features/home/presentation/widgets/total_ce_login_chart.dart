import 'package:fl_chart/fl_chart.dart';
import 'package:monitoring/core/app_bloc_builder.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/presentation/manager/login_details/login_details_cubit.dart';
import 'package:monitoring/features/home/presentation/widgets/build_legend_item.dart';
import 'package:monitoring/features/home/presentation/widgets/decorated_container.dart';

class TotalCELoginChart extends StatelessWidget {
  final int loggedInUsers;
  final int loggedOutUsers;

  const TotalCELoginChart({
    super.key,
    required this.loggedInUsers,
    required this.loggedOutUsers,
  });

  @override
  Widget build(BuildContext context) {
    Widget pieChartWidget(LoginDetailsState state) => SizedBox(
          height: context.heightPct(0.10),
          width: context.widthPct(context.isLandscape ? 0.10 : 0.40),
          child: PieChart(
            PieChartData(
              sections: state.loginDetails!.sectionList,
              sectionsSpace: 0,
              centerSpaceRadius: 0,
            ),
          ),
        );

    Widget legendsWidget(LoginDetailsState state) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: state.loginDetails!.legends,
        );

    return DecoratedContainer(
      child: AppBlocBuilder<LoginDetailsCubit, LoginDetailsState>(
          onSuccess: (context, state) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // Title
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  "Total Users Login Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                "Total Users: ${state.loginDetails!.totalUsers}",
                style: const TextStyle(fontSize: 14, color: Colors.black),
              ),
              // Assigned Machines Count
              Wrap(
                // mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                //       // Assigned Machines Counts
                children: state.loginDetails!.userData
                    .map<Widget>(
                      (e) => Text(
                        "Total ${e.designation} Users: ${e.total}",
                        style:
                            const TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 10),

              // Pie Chart
              context.widthPx > 630 && context.widthPx < 1060
                  ? Column(
                      // spacing: 40,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        legendsWidget(state),
                        const Gap(30),
                        pieChartWidget(state),
                        const Gap(30),
                      ],
                    )
                  : Row(
                      children: [
                        // Legend
                        Expanded(
                          child: legendsWidget(state),
                        ),
                        Expanded(
                          child: pieChartWidget(state),
                        ),
                      ],
                    ),
            ],
          ),
        );
      }),
    );
  }
}

class AppPieChartSectionData extends PieChartSectionData {
  AppPieChartSectionData({super.color, super.value});

  @override
  bool get showTitle => false;

  @override
  double get radius => 60;
}
