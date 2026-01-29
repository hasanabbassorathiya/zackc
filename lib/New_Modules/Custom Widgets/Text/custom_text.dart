import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String label;
  final String? fontFamily;
  final double? fontSize;
  final Color? fontColour;
  final FontWeight? fontWeight;
  final TextAlign? align;
  final double? lineSpacing;
  final TextOverflow? overflow;
  final int? maxLines;

  const CustomText({
    super.key,
    required this.label,
    this.fontSize,
    this.fontColour,
    this.fontWeight,
    this.align,
    this.lineSpacing,
    this.fontFamily,
    this.overflow,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        height: lineSpacing,
        fontSize: fontSize,
        fontFamily: 'Manrope', // Enforce global font
        color: fontColour,
        fontWeight: fontWeight,
      ),
      textAlign: align,
      softWrap: true,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}
