class CompliantServiceRequest {
  final String service;

  CompliantServiceRequest({required this.service});

  Map<String, dynamic> toJson() => {'service': service};
}
