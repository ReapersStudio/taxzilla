class UpdateVendorRequest {
  final List<String> vendorTypes;

  UpdateVendorRequest({
    required this.vendorTypes,
  });

  Map<String, dynamic> toJson() => {'vendorTypes': vendorTypes};
}
