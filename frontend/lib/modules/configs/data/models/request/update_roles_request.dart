class UpdateRolesRequest {
  String? cro;
  String? admin;

  UpdateRolesRequest({
    this.admin,
    this.cro,
  });

  factory UpdateRolesRequest.fromJson(Map<String, dynamic> json) {
    return UpdateRolesRequest(
      cro: json['cro'] as String?,
      admin: json['admin'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        if (cro != null) 'cro': cro,
        if (admin != null) 'admin': admin,
      };
}
