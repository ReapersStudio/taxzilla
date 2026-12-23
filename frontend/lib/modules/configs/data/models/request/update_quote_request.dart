class UpdateQuoteRequest {
  String quoteOfTheDay;

  UpdateQuoteRequest({
    required this.quoteOfTheDay,
  });

  Map<String, dynamic> toJson() {
    return {
      'quoteOfTheDay': quoteOfTheDay,
    };
  }

  factory UpdateQuoteRequest.fromJson(Map<String, dynamic> json) {
    return UpdateQuoteRequest(
      quoteOfTheDay: json['quoteOfTheDay'] as String,
    );
  }
}
