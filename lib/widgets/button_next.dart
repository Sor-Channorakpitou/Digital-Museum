import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ButtonNext extends StatelessWidget {
  final String text;
  final Widget routePage;

  const ButtonNext({super.key, required this.text, required this.routePage});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => routePage
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            Icon(Icons.arrow_forward),

            Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: AppColors.background),
            ),
          ],
        ),
      ),
    );
  }
}
