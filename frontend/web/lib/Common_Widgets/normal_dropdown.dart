import 'package:flutter/material.dart';

class NormalDropdown extends StatefulWidget {
  final String? label;
  final IconData icon;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;
  final bool enabled;

  final MaterialStateProperty<Color>? iconColor;
  final MaterialStateProperty<TextStyle>? labelStyle;
  final MaterialStateProperty<TextStyle>? textStyle;
  final MaterialStateProperty<Decoration>? shape;

  final Color? iconEnabledColor;
  final Color? iconDisabledColor;

  final double? height;
  final double? width;

  const NormalDropdown(
      {super.key,
      this.label,
      this.icon = Icons.arrow_drop_down,
      required this.items,
      this.selectedValue,
      this.onChanged,
      this.enabled = true,
      this.shape,
      this.labelStyle,
      this.textStyle,
      this.iconDisabledColor,
      this.iconEnabledColor,
      this.iconColor,
      this.height,
      this.width});

  @override
  State<NormalDropdown> createState() => _NormalDropdownState();
}

class _NormalDropdownState extends State<NormalDropdown> {
  String? value;
  bool enabled = true;

  @override
  void initState() {
    super.initState();
    value = widget.selectedValue;
    enabled = widget.enabled;
  }

  @override
  void didUpdateWidget(NormalDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedValue != oldWidget.selectedValue) {
      value = widget.selectedValue;
    }

    if (widget.enabled != oldWidget.enabled) {
      enabled = widget.enabled;
    }
  }

  @override
  Widget build(BuildContext context) {
    Decoration? shp = widget.shape
        ?.resolve(<MaterialState>{if (!enabled) MaterialState.disabled});

    Color? icnColor = widget.iconColor
        ?.resolve(<MaterialState>{if (!enabled) MaterialState.disabled});

    TextStyle? lblStyle = widget.labelStyle
        ?.resolve(<MaterialState>{if (!enabled) MaterialState.disabled});

    TextStyle? txtStyle = widget.textStyle
        ?.resolve(<MaterialState>{if (!enabled) MaterialState.disabled});

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label case var lbl?)
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Text(
              lbl,
              style: lblStyle,
            ),
          ),
        Container(
          decoration: shp,
          child: DropdownButton<String>(
            focusColor: Colors.transparent,
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            items: widget.items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item),
              );
            }).toList(),
            alignment: Alignment.centerLeft,
            value: value,
            onChanged: enabled
                ? (val) {
                    setState(() {
                      value = val;
                    });
                    widget.onChanged?.call(val);
                  }
                : null,
            style: txtStyle,
            icon: Icon(widget.icon, color: icnColor),
            dropdownColor: Colors.white,
            isDense: true,
            underline: Container(),
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
          ),
        ),
      ],
    );
  }
}
