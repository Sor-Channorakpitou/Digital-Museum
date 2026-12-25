import 'package:digital_museum/main.dart';
import 'package:digital_museum/widgets/language_button.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String headerName;

  const Header({super.key, required this.headerName});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          child: Row(
            spacing: 10,
            children: [
              BackButton(),
              Text(
                headerName,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ],
          ),
        ),

        LanguageButton(
          currentLanguage: appState.currentLanguage,
          onLanguageChanged: (language) => appState.setLanguage(language),
        ),
      ],
    );
  }
}
