import 'package:monitoring/common_libs.dart';
import 'package:monitoring/utils/extensions/string_extensions.dart';

class AppDateRangePickerWidget extends StatelessWidget {
  final ValueNotifier<DateTime> fromDate;
  final ValueNotifier<DateTime> toDate;
  final void Function()? onPressed;

  const AppDateRangePickerWidget(
      {super.key,
      required this.fromDate,
      required this.toDate,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    List<Widget> _widgets(toDateValue, fromDateValue) => [
          Row(
            children: [
              const Text('From Date : '),
              _DateSelectorItem(
                selectedDate: fromDate,
                firstDate: DateTime(2022),
                lastDate: toDateValue,
              ),
            ],
          ),
          // const Gap(20),
          Row(
            children: [
              const Text('To Date : '),
              _DateSelectorItem(
                selectedDate: toDate,
                firstDate: fromDateValue,
                lastDate: DateTime.now(),
              ),
            ],
          ),
          // const Gap(20),
          AppBtn(
            onPressed: onPressed,
            semanticLabel: "Search",
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            child: const Text('Search'),
          ),
        ];
    return ValueListenableBuilder(
        valueListenable: fromDate,
        builder: (context, fromDateValue, child) {
          return ValueListenableBuilder(
              valueListenable: toDate,
              builder: (context, toDateValue, child) {
                return context.isLandscape
                    ? Row(
                        spacing: 20,
                        children: _widgets(toDateValue, fromDateValue),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 20,
                        children: _widgets(toDateValue, fromDateValue),
                      );
              });
        });
  }
}

class _DateSelectorItem extends StatelessWidget {
  final ValueNotifier<DateTime> selectedDate;
  final DateTime firstDate;
  final DateTime lastDate;

  const _DateSelectorItem(
      {required this.selectedDate,
      required this.firstDate,
      required this.lastDate});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12))),
        onPressed: () async {
          var picked = await showDatePicker(
              context: context,
              builder: (context, child) {
                return Theme(
                  data: ThemeData.light().copyWith(
                    colorScheme: ColorScheme.light(
                      primary: $styles.colors.accent1,
                      onPrimary: $styles.colors.black, // header text color
                    ),
                  ),
                  child: child!,
                );
              },
              initialDate: selectedDate.value,
              firstDate: firstDate,
              lastDate: lastDate);

          if (!context.mounted || picked == null) return;

          TimeOfDay.fromDateTime(selectedDate.value);
          var time = await showTimePicker(
              builder: (context, child) {
                return Theme(
                  data: ThemeData.light().copyWith(
                    colorScheme: ColorScheme.light(
                      primary: $styles.colors.accent1,
                      onPrimary: $styles.colors.black, // header text color
                    ),
                  ),
                  child: child!,
                );
              },
              context: context,
              initialTime: TimeOfDay.now());
          if (time != null) {
            selectedDate.value =
                picked.copyWith(hour: time.hour, minute: time.minute);
          }
        },
        child: Text(selectedDate.value.toString().yyyyMMddHHmm));
  }
}
