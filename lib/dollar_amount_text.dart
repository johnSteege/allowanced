import 'package:material_ui/material_ui.dart';

class DollarAmountText extends StatelessWidget {
  const new(this._amount, {super.key, this._style});

  final int _amount;
  final TextStyle? _style;

  @override
  Widget build(BuildContext context) {
    Color c = Colors.green;
    if (_amount < 0) {
      c = Colors.red;
    }

    return Text('\$$_amount', style: TextStyle(color: c).merge(_style));
  }
}
