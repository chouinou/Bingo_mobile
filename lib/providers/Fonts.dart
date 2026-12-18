import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

// Remplace FontStyle par TextStyle
final TitleStyleProvider = Provider<TextStyle>((ref) {
  return GoogleFonts.crimsonPro();
});
final DateFieldStyleProvider = Provider<TextStyle>((ref) {
  return GoogleFonts.ptSans();
});
