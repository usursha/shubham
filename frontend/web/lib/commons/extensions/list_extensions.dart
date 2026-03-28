extension ListOps<T> on List<T> {
  String joinWithAnd() {
    if (isEmpty) {
      return '';
    } else if (length == 1) {
      return first.toString();
    } else if (length == 2) {
      return '${this[0].toString()} and ${this[1].toString()}';
    } else {
      // Join all but the last two with commas
      final String initialPart = sublist(0, length - 2).join(', ');
      // Join the second-to-last and last with "and"
      final String lastPart = '${this[length - 2]} and $last';
      return '$initialPart, $lastPart';
    }
  }
}
