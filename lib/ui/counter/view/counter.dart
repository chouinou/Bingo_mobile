import 'package:bingo_mobile/ui/core/shared/BirthField.dart';
import 'package:bingo_mobile/ui/core/shared/app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bingo_mobile/providers/screen_providers.dart';
import 'package:bingo_mobile/providers/ColorsProviders.dart';
import 'package:bingo_mobile/ui/core/shared/Title.dart';
import 'package:bingo_mobile/ui/core/shared/PlacesField.dart';
import 'package:bingo_mobile/providers/Fonts.dart';
class Counter extends ConsumerStatefulWidget {
  const Counter({super.key});
  @override
  ConsumerState<Counter> createState() => _CounterState();
}

class _CounterState extends ConsumerState<Counter> {
  // -1 signifie qu'aucun lieu n'est sélectionné au départ (0 pour sélectionner le 1er)
  int selectedPlaceIndex = -1;

  @override
  Widget build(BuildContext context) {
    final width = ref.watch(screenWidthProvider);
    final height = ref.watch(screenHeightProvider);
    final color = ref.watch(primaryColor);
    //
    final List<String> places = ['Severine', 'Leclerc'];
    final List<String> moisEnFrancais = [
      'Janvier', 'Février', 'Mars', 'Avril', 'Mai', 'Juin',
      'Juillet', 'Août', 'Septembre', 'Octobre', 'Novembre', 'Décembre'
    ];

    return SafeArea(
      top: false,
      child: AppScaffold(
        title: 'Comptage',
        selectedIndex: 0,
        actions: [
          Image.asset(
            ref.watch(IconsApp),
            fit: BoxFit.contain,
            width: width * 0.25,
          ),
        ],
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.035,
            vertical: height * 0.01,
          ),
          child: SingleChildScrollView(
            child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: height * 0.007,
            children: [
              TitleBingo(
                title: 'Lieux',
                path: 'assets/svg/Location.svg',
                fit: BoxFit.contain,
                width: width * 0.04,
                height: height * 0.03,
                foreground: const Color(0xFF000000),
                baseStyle: ref.watch(TitleStyleProvider),
                fontSize: width * 0.065,
                fontStyle: FontStyle.normal,
                SvgColor: color,
                textBaseline: TextBaseline.alphabetic,
                fontWeight: FontWeight.w500,
              ),
              // Un ListView horizontal dans une Column DOIT avoir une hauteur fixe
              SizedBox(
                height: height * 0.12,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal, // Défilement horizontal
                  itemCount: places.length, // Taille dynamique basée sur le tableau
                  separatorBuilder: (context, index) => SizedBox(width: width * 0.05),
                  itemBuilder: (context, index) {
                    // Vérifie si cet élément précis est sélectionné
                    final bool isCurrentSelected = selectedPlaceIndex == index;
                    return PlacesField(
                      width: width * 0.28,
                      height: height * 0.12,
                      color: color,
                      alignment: Alignment.center,
                      borderRadius: 12,
                      places: places[index],
                      // Passe 1 si cette carte est choisie, sinon 0
                      selectedIndex: isCurrentSelected ? 1 : 0,
                      onTap: () {
                        setState(() {
                          selectedPlaceIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
              TitleBingo(
                title: 'Date & Heures',
                path: 'assets/svg/Time.svg',
                fit: BoxFit.contain,
                width: width * 0.04,
                height: height * 0.03,
                foreground: const Color(0xFF000000),
                baseStyle: ref.watch(TitleStyleProvider),
                fontSize: width * 0.065,
                fontStyle: FontStyle.normal,
                SvgColor: color,
                textBaseline: TextBaseline.alphabetic,
                fontWeight: FontWeight.w500,
              ),
              Container(
                width: width * 0.8,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.008,
                ),
                child: Row(
                  children: [
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: true,
                      isLast: false,
                      placeholder: DateTime.now().day.toString(),
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: false,
                      isLast: false,
                      placeholder: moisEnFrancais[DateTime.now().month - 1],
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 4,
                      isFirst: false,
                      isLast: true,
                      placeholder: DateTime.now().year.toString(),
                    ),
                  ],
                ),
              ),
              Container(
                width: width * 0.8 / 2,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.008,
                ),
                child: Row(
                  children: [
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: true,
                      isLast: false,
                      placeholder:DateTime.now().hour.toString(),
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: false,
                      isLast: true,
                      placeholder: DateTime.now().minute.toString(),
                    ),
                  ],
                ),
              ),
              TitleBingo(
                title: 'Comptage',
                path: 'assets/svg/Calculator.svg',
                fit: BoxFit.contain,
                width: width * 0.04,
                height: height * 0.03,
                foreground: const Color(0xFF000000),
                baseStyle: ref.watch(TitleStyleProvider),
                fontSize: width * 0.065,
                fontStyle: FontStyle.normal,
                SvgColor: color,
                textBaseline: TextBaseline.alphabetic,
                fontWeight: FontWeight.w500,
              ),
              Container(
                width: width * 0.8,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.008,
                ),
                child: Row(
                  children: [
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: true,
                      isLast: false,
                      placeholder: "> 3ans",
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: false,
                      isLast: false,
                      placeholder: "Enfant H",
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 4,
                      isFirst: false,
                      isLast: true,
                      placeholder: "Enfant F",
                    ),
                  ],
                ),
              ),
              Container(
                width: width * 0.8 / 2,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.008,
                ),
                child: Row(
                  children: [
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: true,
                      isLast: false,
                      placeholder:"Ados H",
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: false,
                      isLast: true,
                      placeholder:"Ados F",
                    ),
                  ],
                ),
              ),
              Container(
                width: width * 0.8 / 2,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.008,
                ),
                child: Row(
                  children: [
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: true,
                      isLast: false,
                      placeholder:"Adultes H",
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: false,
                      isLast: true,
                      placeholder: "Adultes F",
                    ),
                  ],
                ),
              ),
              Container(
                width: width * 0.8 / 2,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.008,
                ),
                child: Row(
                  children: [
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: true,
                      isLast: false,
                      placeholder:"Senior H",
                    ),
                    Field(
                      width: width,
                      height: height,
                      color: color,
                      months: moisEnFrancais,
                      type: TextInputType.number,
                      flex: 2,
                      length: 2,
                      isFirst: false,
                      isLast: true,
                      placeholder:"Senior F",
                    ),
                  ],
                ),
              ),
            ],
          ),)
        ),
      ),
    );
  }
}
