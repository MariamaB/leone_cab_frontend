class Config {
  // Setze dies auf true in der Produktion, false im Entwicklungsmodus
  static const bool isProduction = false;

  static String get baseUrl {
    if (isProduction) {
      return 'https://api.meine-produktion.com';
    } else {
      return 'http://10.0.2.2:5000'; // Für Android Emulator
      // return 'http://localhost:5000';
    }
  }
}
