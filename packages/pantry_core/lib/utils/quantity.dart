/// Quantities are free-form text — "3", "400 g", "2 x 1 L" — so stepping one
/// rewrites the first number and leaves everything around it untouched. A
/// number may lead with its decimal point (".5"), as the stock rules read it.
final _firstNumber = RegExp(r'\d*\.?\d+');

const int _maxQuantity = 9999;

/// The distance between neighbouring values on the quantity grid at [value]:
/// a 1-5-10 progression per decade, so the step grows with the number it
/// applies to. Without it, walking "400 g" up to "500 g" takes a hundred taps.
int _stepAt(num value) {
  if (value < 10) return 1;
  var decade = 10;
  while (decade * 10 <= value) {
    decade *= 10;
  }
  return value < 5 * decade ? decade ~/ 2 : decade;
}

/// The first grid value above [value]; off-grid numbers land on the grid rather
/// than carrying their offset along (123 → 150 → 200, 0.5 → 1).
int _gridUp(num value) {
  final step = _stepAt(value);
  return (value / step).floor() * step + step;
}

/// The first grid value below [value], never below [min]. A whole number takes
/// its step from `value - 1` so a value sitting on a band boundary descends
/// into the band beneath it (10 → 9, not 10 → 5); a fractional value is
/// already above its own floor (1.5 → 1).
num _gridDown(num value, int min) {
  if (value <= min) return value < 0 ? 0 : value;
  final base = value == value.truncate() ? value - 1 : value;
  final step = _stepAt(base);
  final stepped = (base / step).floor() * step;
  return stepped < min ? min : stepped;
}

/// A whole number past what an int holds reads as nothing, so the stepper
/// leaves it alone.
num? _numberIn(RegExpMatch match) {
  final text = match.group(0)!;
  return text.contains('.') ? double.tryParse(text) : int.tryParse(text);
}

String _format(num value) =>
    value == value.truncate() ? '${value.toInt()}' : '$value';

/// Step the number inside [quantity] one grid value up ([direction] positive)
/// or down, keeping the unit and any surrounding text. A quantity with no
/// number at all gains a leading "1" when stepped up. Steps down stop at
/// [min]: 0 for what is on hand, 1 for an amount to buy.
String stepQuantity(String quantity, int direction, {int min = 0}) {
  final match = _firstNumber.firstMatch(quantity);
  if (match == null) {
    if (direction <= 0) return quantity;
    return quantity.isEmpty ? '1' : '1 $quantity';
  }
  final current = _numberIn(match);
  if (current == null) return quantity;
  final stepped = direction > 0 ? _gridUp(current) : _gridDown(current, min);
  final next = stepped > _maxQuantity ? _maxQuantity : stepped;
  return quantity.replaceRange(match.start, match.end, _format(next));
}

/// Whether [quantity] holds a number that [stepQuantity] can take down a grid
/// value without going below [min].
bool canStepDown(String quantity, {int min = 0}) {
  final match = _firstNumber.firstMatch(quantity);
  if (match == null) return false;
  final current = _numberIn(match);
  return current != null && current > min;
}
