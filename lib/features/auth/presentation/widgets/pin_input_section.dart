import 'package:flutter/material.dart';
import 'pin_input_field.dart';

class PinInputSection extends StatelessWidget {
  final int pinLength;

  const PinInputSection({
    Key? key,
    required this.pinLength,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        6,
        (index) => PinInputField(
          value: index < pinLength ? '*' : null,
          isFocused: index == pinLength,
          index: index,
        ),
      ),
    );
  }
}
