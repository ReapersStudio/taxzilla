class NextRecurrenceRequest {
  final DateTime startDate;

  NextRecurrenceRequest({required this.startDate});

  Map<String, dynamic> toJson() =>
      {'startDate': startDate.toLocal().toIso8601String()};
}
