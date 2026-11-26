enum JobType {
  fullTime('full_time', 'To\'liq stavka'),
  partTime('part_time', 'Yarim stavka'),
  remote('remote', 'Masofaviy'),
  internship('internship', 'Amaliyot');

  const JobType(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static JobType parse(String value) =>
      JobType.values.firstWhere((t) => t.apiValue == value, orElse: () => JobType.fullTime);
}

enum JobStatus {
  open('open', 'Ochiq'),
  closed('closed', 'Yopilgan'),
  hidden('hidden', 'Yashirilgan');

  const JobStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static JobStatus parse(String value) =>
      JobStatus.values.firstWhere((s) => s.apiValue == value, orElse: () => JobStatus.open);
}
