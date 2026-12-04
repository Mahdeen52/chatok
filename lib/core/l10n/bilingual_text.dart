class BilingualText {
  const BilingualText(this.en, this.bn);

  final String en;
  final String bn;

  String forLanguage(String languageCode) {
    return languageCode == 'bn' ? bn : en;
  }
}
