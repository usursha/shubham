import 'package:monitoring/common_libs.dart';

class LastUpdatedWidget extends StatelessWidget {
  const LastUpdatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text("Last Updated: ${DateTime.now().toLocal()}"),
        Gap(10),
      ],
    );
  }
}
