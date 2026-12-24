class LocalizedText {
  final String en;
  final String km;
  final String fr;

  const LocalizedText({required this.en, required this.km, required this.fr});

  String get(String lang) {
    switch (lang) {
      case 'km':
        return km;
      case 'fr':
        return fr;
      default:
        return en;
    }
  }
}
