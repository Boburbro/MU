enum ApplicationStatus {
  applied('applied', 'Yuborildi'),
  inReview('in_review', 'Ko\'rib chiqilmoqda'),
  interview('interview', 'Intervyu'),
  rejected('rejected', 'Rad etildi');

  const ApplicationStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static ApplicationStatus parse(String value) =>
      ApplicationStatus.values.firstWhere((s) => s.apiValue == value, orElse: () => ApplicationStatus.applied);
}
