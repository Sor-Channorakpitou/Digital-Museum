import 'package:digital_museum/screens/home_screen.dart';
import 'package:digital_museum/services/exhibit_service.dart';
import 'package:digital_museum/services/gallery_service.dart';
import 'package:digital_museum/state/app_state.dart';
import 'package:digital_museum/theme/app_theme.dart';
import 'package:flutter/material.dart';

final appState = AppState();
final exhibitService = ExhibitService();
final galleryService = GalleryService();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
        animation: appState,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: AppTheme.theme(language: appState.language),
              home: HomeScreen(
                  exhibitService: exhibitService,
                  galleryService: galleryService
              )
          );
        },
    );
  }
}
