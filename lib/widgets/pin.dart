import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A customizable PIN entry text field for Flutter.
/// Replaces the discontinued pin_entry_text_field package.
class PinEntryTextField extends StatefulWidget {
  final String? lastPin;
  final int fields;
  final ValueChanged<String>? onSubmit;
  final double fieldWidth;
  final double fontSize;
  final bool isTextObscure;
  final bool showFieldAsBox;
  final Color cursorColor;
  final Color boxColor;
  final Color textColor;

  const PinEntryTextField({
    super.key,
    this.lastPin,
    this.fields = 4,
    this.onSubmit,
    this.fieldWidth = 40.0,
    this.fontSize = 20.0,
    this.isTextObscure = false,
    this.showFieldAsBox = false,
    this.cursorColor = Colors.blue,
    this.boxColor = Colors.blue,
    this.textColor = Colors.blue,
  }) : assert(fields > 0);

  @override
  State<PinEntryTextField> createState() => _PinEntryTextFieldState();
}

class _PinEntryTextFieldState extends State<PinEntryTextField> {
  late List<String> _pin;
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _textControllers;

  Widget textFields = const SizedBox.shrink();

  @override
  void initState() {
    super.initState();
    _pin = List.filled(widget.fields, '');
    _focusNodes = List.generate(widget.fields, (_) => FocusNode());
    _textControllers = List.generate(widget.fields, (_) => TextEditingController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        if (widget.lastPin != null && widget.lastPin!.length <= widget.fields) {
          for (var i = 0; i < widget.lastPin!.length; i++) {
            _pin[i] = widget.lastPin![i];
            _textControllers[i].text = widget.lastPin![i];
          }
        }
        textFields = generateTextFields(context);
      });
    });
  }

  @override
  void dispose() {
    for (final controller in _textControllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  Widget generateTextFields(BuildContext context) {
    final fields = List<Widget>.generate(
      widget.fields,
      (int i) => buildTextField(i, context, i == 0),
    );

    if (_pin.isNotEmpty && _pin.first.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          FocusScope.of(context).requestFocus(_focusNodes[0]);
        }
      });
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      verticalDirection: VerticalDirection.down,
      children: fields,
    );
  }

  void clearTextFields() {
    for (final controller in _textControllers) {
      controller.clear();
    }
    _pin = List.filled(widget.fields, '');
  }

  Widget buildTextField(int i, BuildContext context, [bool autofocus = false]) {
    final lastDigit = _textControllers[i].text;

    return Container(
      width: widget.fieldWidth,
      margin: const EdgeInsets.only(right: 10.0),
      child: TextField(
        controller: _textControllers[i],
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        textAlign: TextAlign.center,
        cursorColor: widget.cursorColor,
        maxLength: 1,
        autofocus: autofocus,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: widget.textColor,
          fontSize: widget.fontSize,
        ),
        focusNode: _focusNodes[i],
        obscureText: widget.isTextObscure,
        decoration: InputDecoration(
          counterText: '',
          enabledBorder: widget.showFieldAsBox
              ? OutlineInputBorder(
                  borderSide: BorderSide(width: 1.0, color: widget.boxColor),
                )
              : null,
          focusedBorder: widget.showFieldAsBox
              ? OutlineInputBorder(
                  borderSide: BorderSide(width: 2.0, color: widget.boxColor),
                )
              : null,
        ),
        onChanged: (String str) {
          setState(() {
            _pin[i] = str;
          });
          if (i + 1 != widget.fields) {
            _focusNodes[i].unfocus();
            if (lastDigit.isNotEmpty && _pin[i].isEmpty) {
              FocusScope.of(context).requestFocus(_focusNodes[i - 1]);
            } else {
              FocusScope.of(context).requestFocus(_focusNodes[i + 1]);
            }
          } else {
            _focusNodes[i].unfocus();
            if (lastDigit.isNotEmpty && _pin[i].isEmpty) {
              FocusScope.of(context).requestFocus(_focusNodes[i - 1]);
            }
          }
          if (_pin.every((String digit) => digit.isNotEmpty)) {
            widget.onSubmit?.call(_pin.join());
          }
        },
        onSubmitted: (String str) {
          if (_pin.every((String digit) => digit.isNotEmpty)) {
            widget.onSubmit?.call(_pin.join());
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return textFields;
  }
}
