import 'package:monitoring/common_libs.dart';

class BuildLegendItem extends StatelessWidget {
  final Color color;
  final int count;
  final String label;

  const BuildLegendItem(this.color, this.count, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Gap(5),
        Text(
          "$count",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Gap(5),
        Text(
          label,
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
