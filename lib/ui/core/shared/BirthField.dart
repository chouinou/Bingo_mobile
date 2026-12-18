import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Field extends StatefulWidget {
  const Field({
    super.key,
    required this.width,
    required this.height,
    required this.color,
    required this.months,
    required this.type,
    required this.flex,
    required this.length,
    required this.isFirst,
    required this.isLast,
    required this.placeholder,
  });

  final double width;
  final double height;
  final Color color;
  final List<String> months;
  final TextInputType type;
  final int flex;
  final int length;
  final bool isFirst;
  final bool isLast;
  final String placeholder;

  @override
  State<Field> createState() => _FieldState();
}

class _FieldState extends State<Field> {

  // Gestion du focus
  late FocusNode focusNode;

  // Couleurs
  final Color activeColor = const Color(0xFFF1840F);
  final Color inactiveColor = const Color(0xFF000000);

  late TextEditingController controller;

  @override
  void initState() {
    super.initState();

    focusNode = FocusNode();

    controller = TextEditingController(
      text: focusNode.hasFocus ? widget.placeholder : "",
    );

    focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    focusNode.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: widget.flex,
      child: CupertinoTextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: widget.type,
        textAlign: TextAlign.center,
        maxLength: widget.length,
        style: TextStyle(
          color: focusNode.hasFocus
              ? const Color(0xFFF1840F)
              : const Color(0xFF000000),
          fontSize: widget.width * 0.045,
          fontFamily: 'PT sans',
          fontWeight: focusNode.hasFocus ? FontWeight.w500 : FontWeight.w300,
          fontStyle: FontStyle.normal,
          overflow: TextOverflow.fade
        ),
        placeholder: widget.placeholder,
        placeholderStyle: TextStyle(
          color: const Color(0xFF000000).withValues(alpha: 1.0),
          fontSize: widget.width * 0.045,
          fontFamily: 'PT sans',
          fontWeight: FontWeight.w300,
          fontStyle: FontStyle.normal,
        ),
        padding: EdgeInsets.symmetric(
          vertical: widget.height * 0.0248,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(widget.isFirst ? 8 : 0),
            bottomLeft: Radius.circular(widget.isFirst ? 8 : 0),
            topRight: Radius.circular(widget.isLast ? 8 : 0),
            bottomRight: Radius.circular(widget.isLast ? 8 : 0),
          ),

          border: Border(
            right: BorderSide(
              color: widget.isLast
                  ? Colors.transparent
                  : activeColor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
