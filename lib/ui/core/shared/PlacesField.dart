import 'package:flutter/material.dart';
import 'package:bingo_mobile/providers/Fonts.dart';
import 'package:bingo_mobile/providers/ColorsProviders.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class PlacesField extends StatelessWidget {
  const PlacesField({
    super.key,
    required this.width,
    required this.height,
    required this.color,
    required this.alignment,
    required this.borderRadius,
    required this.places,
    required this.selectedIndex,
    this.onTap,
  });

  final double width;
  final double height;
  final Color color;
  final AlignmentGeometry alignment;
  final double borderRadius;
  final String places;
  final int selectedIndex;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // Vérifie si selectedIndex est supérieur à 0
    final bool isSelected = selectedIndex > 0;

    return Card(
      margin: EdgeInsets.zero,
      // Fond blanc si non sélectionné (ou Colors.transparent si tu préfères)
      color: isSelected ? null : Colors.transparent,
      // Pas d'ombre quand la carte n'est pas sélectionnée
      elevation: isSelected ? 2 : 0,
      shadowColor: color.withValues(alpha: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        // Bordure orange #F1840F uniquement si selectedIndex <= 0
        side: isSelected
            ? BorderSide.none
            : const BorderSide(
          color: Color(0xFFF1840F),
          width: 1.5, // Tu peux ajuster l'épaisseur ici
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          alignment: alignment,
          padding: EdgeInsets.symmetric(
            vertical: height * 0.05,
            horizontal: width * 0.05,
          ),
          width: width,
          height: height,
          // Applique le dégradé uniquement si selectedIndex > 0
          decoration: isSelected
              ? BoxDecoration(
            color: color,
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              stops: const [0.0, 0.5, 1.0],
              colors: [
                const Color(0xFFEDB374).withAlpha(100),
                const Color(0xCCF1840F),
                const Color(0xFFF1840F),
              ],
            ),
          )
              : null,
          child: Consumer(builder: (context, ref, child){
            return Text(places,style:TextStyle(
              fontWeight: FontWeight(300),
              fontSize:width * 0.22,
              color:ref.watch(textColor),
              fontFamily:ref.watch(TitleStyleProvider).fontFamily,
            ),);
          })
        ),
      ),
    );
  }
}
