import 'package:monitoring/common_libs.dart';

class DecoratedContainer extends StatelessWidget {
  final Widget child;
  final BoxConstraints? constraints;
  const DecoratedContainer({
    super.key,
    required this.child,
    this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // constraints: BoxConstraints(maxHeight: 250),
      constraints: constraints,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(5)),
      child: child,
    );
  }
}
