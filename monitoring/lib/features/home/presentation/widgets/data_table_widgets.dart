import 'package:monitoring/common_libs.dart';
import 'package:monitoring/widgets/tooltip_widget.dart';

class DataColumnValue extends StatelessWidget {
  final String value;
  final void Function()? onTap;
  const DataColumnValue(this.value, {super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ));
  }
}

class DataCellValue extends StatelessWidget {
  final String value;
  final void Function()? onTap;
  final bool disableTap;
  const DataCellValue(this.value,
      {super.key, this.onTap, this.disableTap = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: disableTap ? null : onTap,
        onDoubleTap: disableTap
            ? null
            : () {
                Clipboard.setData(
                    ClipboardData(text: value.isEmpty ? '' : value));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text(
                    'Copied to clipboard',
                    style: TextStyle(color: Colors.black),
                  )),
                );
              },
        child: TooltipWidget(
          message: value,
          child: Text(
            value,
            textAlign: TextAlign.center,
          ),
        ));
  }
}
