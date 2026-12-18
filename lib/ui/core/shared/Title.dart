import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TitleBingo extends StatelessWidget {
  const TitleBingo({
    super.key,
    required this.title,
    required this.path,
    required this.fit,
    required this.width,
    required this.height,
    required this.foreground,
    this.fontFamily, // Optionnel si tu utilises baseStyle
    this.baseStyle,  // Nouveau paramètre pour GoogleFonts
    required this.fontSize,
    required this.fontStyle,
    required this.SvgColor,
    required this.textBaseline,
    required this.fontWeight,
  });

  final String title;
  final String path;
  final BoxFit fit;
  final double width;
  final double height;
  final Color foreground;
  final String? fontFamily;
  final TextStyle? baseStyle;
  final double fontSize;
  final FontStyle fontStyle;
  final Color SvgColor;
  final TextBaseline textBaseline;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    // Fusionne baseStyle (GoogleFonts) avec tes propriétés personnalisées
    final effectiveStyle = (baseStyle ?? const TextStyle()).copyWith(
      color: foreground,
      fontFamily: (fontFamily != null && fontFamily!.isNotEmpty)
          ? fontFamily
          : baseStyle?.fontFamily,
      fontSize: fontSize,
      fontStyle: fontStyle,
      textBaseline: textBaseline,
      fontWeight: fontWeight,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          path,
          width: width,
          height: height,
          fit: fit,
          colorFilter: ColorFilter.mode(
            SvgColor,
            BlendMode.srcIn,
          ),
        ),
        Text(
          title,
          style: effectiveStyle,
        ),
      ],
    );
  }
}
