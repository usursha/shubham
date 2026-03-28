import 'package:flutter/material.dart';

extension ColorOps on Color {
  Color withTransparency(double val) => withValues(alpha: val);
}
